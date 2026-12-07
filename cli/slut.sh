#!/bin/bash

syms=("🍎" "🍏" "🍊" "🍋" "🍋‍🟩" "🍌" "🍍" "🍉" "🍅" "🥝" "🍇" "🥭" "🍐" "🍓" "🫐" "🥥" "🥑" "🌶️" "☕" "🫑" "🍈")
cnt=${#syms[@]}
cols=(196 208 226 46 51 21 201)
ccnt=${#cols[@]}
txt="LET'S GO GAMBLING!!!"
win="HOLY MOLY!!!!!"
rnd() {
    local b
    b=$(od -An -N1 -tu1 /dev/urandom | tr -d ' ')
    echo "${syms[$((b % cnt))]}"
}
rbw() {
    printf "\e[1;38;5;%sm%s\e[0m" "${cols[$(( $2 % ccnt ))]}" "$1"
}
u16() {
    od -An -N2 -tu2 /dev/urandom | tr -d ' '
}
tput civis
trap "tput cnorm; exit" INT TERM
while true; do
    r1=$(rnd)
    r2=$(rnd)
    r3=$(rnd)
    w=$(u16)
    if [[ "$r1" != "🍈" || "$r2" != "🍈" || "$r3" != "🍈" ]]; then
        if (( w < 655 )); then
            while [[ "$r1" == "🍈" ]]; do r1=$(rnd); done
            r2=$r1
            r3=$r1
        elif (( w < 786 )); then
            r1="🍈"
            r2="🍈"
            while [[ "$r3" == "🍈" ]]; do r3=$(rnd); done
        elif (( w < 3407 )); then
            r1="🍈"
            while [[ "$r2" == "🍈" ]]; do r2=$(rnd); done
            while [[ "$r3" == "🍈" ]]; do r3=$(rnd); done
        else
            while [[ "$r1" == "$r2" && "$r2" == "$r3" ]]; do r3=$(rnd); done
            while [[ "$r1" == "🍈" || "$r2" == "🍈" || "$r3" == "🍈" ]]; do
                [[ "$r1" == "🍈" ]] && r1=$(rnd)
                [[ "$r2" == "🍈" ]] && r2=$(rnd)
                [[ "$r3" == "🍈" ]] && r3=$(rnd)
            done
        fi
    fi
    for ((i=0; i<12; i++)); do
        printf "\r  [ %s | %s | %s ]  %b" "$(rnd)" "$(rnd)" "$(rnd)" "$(rbw "$txt" "$i")"
        sleep 0.07
    done
    for ((i=12; i<18; i++)); do
        printf "\r  [ \e[1m%s\e[0m | %s | %s ]  %b" "$r1" "$(rnd)" "$(rnd)" "$(rbw "$txt" "$i")"
        sleep 0.08
    done
    d=0.09
    n=24
    if [[ "$r1" == "$r2" ]]; then
        d=0.14
        n=28
    fi
    for ((i=18; i<n; i++)); do
        printf "\r  [ \e[1m%s\e[0m | \e[1m%s\e[0m | %s ]  %b" "$r1" "$r2" "$(rnd)" "$(rbw "$txt" "$i")"
        sleep "$d"
    done
    if [[ "$r1" == "🍈" && "$r2" == "🍈" && "$r3" == "🍈" ]]; then
        for ((k=0; k<1000; k++)); do
            printf "\r  [ 🍈 | 🍈 | 🍈 ]  %b          \n" "$(rbw "$win" "$k")"
            sleep 0.2
        done
    elif [[ "$r1" == "$r2" && "$r2" == "$r3" ]]; then
        printf "\r  \e[1;91m[ %s | %s | %s ]  HOLY MOLY!!!          \e[0m\n" "$r1" "$r2" "$r3"
    else
        printf "\r  \e[90m[ %s | %s | %s ]  Aw damn it          \e[0m\n" "$r1" "$r2" "$r3"
    fi
    sleep 0.92
done
