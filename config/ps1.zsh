C1=90
C2=168
C3=216
C4=110
C5=30
C6=24

DISPUSER=""
DISPHOST=""

if [ "$USER" = 'root' ]; then
    C1=196
    DISPUSER="%n"
fi

if [ -n "$SSH_CLIENT" ]; then
    DISPUSER="%n"
    DISPHOST="@%M"
fi

SEG1_START="%F{$C1}%f%K{$C1}"
SEG1="$DISPUSER$DISPHOST"
SEG2_START="%F{$C1}%K{$C2}%f%K{$C2}"
SEG2=" %~ "
SEG3_START="%F{$C2}%K{$C3}%f%K{$C3}"
SEG3=" abc "
SEG4_START="%F{$C3}%K{$C4}%f%K{$C4}"
SEG4=" 123 "
SEG_END="%F{$C4}%k%f%k"

# here be dragons
isthisgit() {
    if [ -d ./.git ] || [ -d ../.git ] || [ -d ../../.git ] || [ -d ../../../.git ]; then
        return 0
    else
        return -1
    fi
}

precmd() {
    # git
    if isthisgit; then
        SEG3=" $(git branch) "
    else
        SEG3=""
    fi
    # python
    if [ -n "$VIRTUAL_ENV_PROMPT" ]; then
        SEG4="  ${VIRTUAL_ENV_PROMPT} "
    else
        SEG4=""
    fi
    PROMPT="${SEG1_START}${SEG1}${SEG2_START}${SEG2}${SEG3_START}${SEG3}${SEG4_START}${SEG4}${SEG_END} "
}
