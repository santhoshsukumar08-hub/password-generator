#!/bin/bash

# ==========================================
# SECUREGEN - ADVANCED PASSWORD GENERATOR
# Mini Project - B.Tech Information Technology
# ==========================================

# Terminal Colors
RED='\033[1;31m'
GREEN='\033[1;32m'
CYAN='\033[1;36m'
YELLOW='\033[1;33m'
BLUE='\033[1;34m'
WHITE='\033[1;37m'
MAGENTA='\033[1;35m'
NC='\033[0m'

# Main Banner
banner() {

    clear

    echo -e "${CYAN}"
    echo "  ███████╗███████╗ ██████╗██╗   ██╗██████╗ ███████╗"
    echo "  ██╔════╝██╔════╝██╔════╝██║   ██║██╔══██╗██╔════╝"
    echo "  ███████╗█████╗  ██║     ██║   ██║██████╔╝█████╗"
    echo "  ╚════██║██╔══╝  ██║     ██║   ██║██╔══██╗██╔══╝"
    echo "  ███████║███████╗╚██████╗╚██████╔╝██║  ██║███████╗"
    echo "  ╚══════╝╚══════╝ ╚═════╝ ╚═════╝ ╚═╝  ╚═╝╚══════╝"
    echo -e "${NC}"

    echo -e "${GREEN}       ADVANCED PASSWORD GENERATOR${NC}"
    echo -e "${YELLOW}       Generate Smart. Stay Secure.${NC}"

    echo "=================================================="
    echo
}

# Password Generator
generate_password() {

    local length=$1
    local charset=""

    [ "$upper" = "y" ] && charset+="ABCDEFGHIJKLMNOPQRSTUVWXYZ"

    [ "$lower" = "y" ] && charset+="abcdefghijklmnopqrstuvwxyz"

    [ "$numbers" = "y" ] && charset+="0123456789"

    [ "$symbols" = "y" ] && charset+='!@#$%^&*()_+=-'

    if [ -z "$charset" ]; then
        echo -e "${RED}Select at least one character type!${NC}"
        return 1
    fi

    password=$(LC_ALL=C tr -dc "$charset" < /dev/urandom | head -c "$length")

}

# Strength Checker
strength_checker() {

    local score=0

    [ "$length" -ge 8 ] && ((score++))
    [ "$length" -ge 12 ] && ((score++))
    [ "$length" -ge 16 ] && ((score++))

    [ "$upper" = "y" ] && ((score++))
    [ "$lower" = "y" ] && ((score++))
    [ "$numbers" = "y" ] && ((score++))
    [ "$symbols" = "y" ] && ((score++))

    echo
    echo -e "${CYAN}PASSWORD STRENGTH${NC}"
    echo "----------------------------"

    if [ "$score" -le 3 ]; then
        echo -e "${RED}WEAK${NC}"
    elif [ "$score" -le 5 ]; then
        echo -e "${YELLOW}MEDIUM${NC}"
    elif [ "$score" -le 6 ]; then
        echo -e "${GREEN}STRONG${NC}"
    else
        echo -e "${MAGENTA}VERY STRONG${NC}"
    fi

    echo "----------------------------"
}

# Main Program
while true
do

    banner

    echo -e "${WHITE}1. Generate Password${NC}"
    echo -e "${WHITE}2. Exit${NC}"

    echo
    read -p "Select Option: " choice

    case $choice in

        1)

            echo
            read -p "Enter Password Length (8-128): " length

            if ! [[ "$length" =~ ^[0-9]+$ ]] ||
               [ "$length" -lt 8 ] ||
               [ "$length" -gt 128 ]; then

                echo -e "${RED}Invalid length! Enter 8-128.${NC}"
                read -p "Press Enter to continue..."
                continue
            fi

            echo
            echo -e "${CYAN}SELECT CHARACTER TYPES${NC}"

            read -p "Include Uppercase? (y/n): " upper
            read -p "Include Lowercase? (y/n): " lower
            read -p "Include Numbers? (y/n): " numbers
            read -p "Include Symbols? (y/n): " symbols

            upper=${upper,,}
            lower=${lower,,}
            numbers=${numbers,,}
            symbols=${symbols,,}

            if [[ ! "$upper" =~ ^[yn]$ ]] ||
               [[ ! "$lower" =~ ^[yn]$ ]] ||
               [[ ! "$numbers" =~ ^[yn]$ ]] ||
               [[ ! "$symbols" =~ ^[yn]$ ]]; then

                echo -e "${RED}Invalid selection! Use y or n.${NC}"
                read -p "Press Enter to continue..."
                continue
            fi

            if [[ "$upper$lower$numbers$symbols" != *y* ]]; then

                echo -e "${RED}Select at least one character type!${NC}"
                read -p "Press Enter to continue..."
                continue
            fi

            echo
            echo -e "${YELLOW}Generating Secure Password...${NC}"

            generate_password "$length"

            echo
            echo "=================================================="

            echo -e "${GREEN}       PASSWORD GENERATED SUCCESSFULLY${NC}"

            echo "=================================================="

            echo
            echo -e "${WHITE}Your Password:${NC}"
            echo -e "${CYAN}$password${NC}"

            echo
            strength_checker

            echo
            read -p "Copy password to clipboard? (y/n): " copy

            if [[ "${copy,,}" == "y" ]]; then

                if command -v xclip >/dev/null 2>&1; then
                    printf '%s' "$password" | xclip -selection clipboard
                    echo -e "${GREEN}Password copied!${NC}"

                elif command -v xsel >/dev/null 2>&1; then
                    printf '%s' "$password" | xsel --clipboard --input
                    echo -e "${GREEN}Password copied!${NC}"

                elif command -v wl-copy >/dev/null 2>&1; then
                    printf '%s' "$password" | wl-copy
                    echo -e "${GREEN}Password copied!${NC}"

                else
                    echo -e "${YELLOW}Clipboard utility unavailable.${NC}"
                fi

            fi

            unset password

            echo
            read -p "Press Enter to return to menu..."

            ;;

        2)

            echo
            echo -e "${GREEN}Thank you for using SECUREGEN!${NC}"
            echo -e "${CYAN}Stay Secure. Stay Protected.${NC}"
            exit 0

            ;;

        *)

            echo -e "${RED}Invalid Option! Try Again.${NC}"
            sleep 1

            ;;

    esac

done
