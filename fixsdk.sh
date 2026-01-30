#/bin/bash

show_usage() {
    echo -e "usage:"
    echo -e "\tfixsdk.sh old_address"
    echo -e "\t\tshow files with old_address"
    echo -e "\tfixsdk.sh old_address new_address"
    echo -e "\t\tsubstitute old_address with new_adress in current dir"
    echo -e "\t\tand subdirs"
}

is_solana_address() {
    local regex="^[A-HJ-NP-Za-km-z1-9]*$"

    if [[ "$1" =~ $regex ]]; then
        # Solana addresses are typically 32-44 chars
        if [ ${#1} -ge 32 -a ${#1} -le 44 ] ; then
            return 0
        else
            return 1
        fi
    else
        return 1
    fi
}

if [[ -z $1 || $1 == -* ]]; then
    show_usage
    exit 1
fi

if [[ $1 ]]; then
    if ! is_solana_address "$1"; then
        echo -e "not valid solana address: $1\n"
        show_usage
        exit 1
    fi
fi

if [[ $1 && -z $2 ]]; then
    grep -rI --exclude-dir node_modules --exclude README.md $1
fi

if [[ $2 ]]; then
    if ! is_solana_address "$2"; then
        echo -e "not valid solana address: $2\n"
        show_usage
        exit 1
    fi
    out="$(grep -lrI --exclude-dir node_modules --exclude README.md $1)"
    for fname in $out; do
        sed -i "s/$1/$2/g" "$fname"
    done
fi
