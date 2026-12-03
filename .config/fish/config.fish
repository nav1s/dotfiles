function t
    set --function result (command tere $argv)
    [ -n "$result" ] && cd -- "$result"
end

function xc
    echo $argv | xclip -sel clipboard
end

function while1
    set --function cmd $argv
    while test 1 -eq 1
        eval $cmd
        if test $status -eq 0
            break
        end
        sleep 1
    end
end

## Variables ##
# set the shell to fish to drop into it when using ranger, su and tmux
set --export SHELL /usr/bin/fish
# set ledger journal path
set --export LEDGER_FILE ~/.local/share/sync/portal/important-docs/journal/current.journal
set -U tide_toolbox_bg_color 458B74

## Abbreviations ##

# general
abbr --add -- wget 'wget --hsts-file=~/.local/share/wget-hsts'
abbr --add -- l lsd
abbr --add -- ll 'lsd -lah'
abbr --add -- ls 'lsd -lah'
abbr --add -- rm trash
abbr --add -- st 'env TERM=xterm-256color ssh'
abbr --add -- ssh-keygen 'ssh-keygen -t ed25519'
abbr --add -- lsb 'lsblk -f'
abbr --add -- td tldr

# zfs
abbr --add -- zlt "zfs list -t snapshot | rg --invert-match 'var'"
abbr --add -- zl "zfs list | rg --invert-match 'var'"

# docker
abbr --add -- d docker
abbr --add -- dc 'docker compose'
abbr --add -- dco 'docker compose up --detach --pull always --remove-orphans'
abbr --add -- dcp 'docker compose pull'
abbr --add -- dcl 'docker compose logs'

# hledger
abbr --add -- h hledger
abbr --add -- ha 'hledger iadd'

# yadm
abbr --add -- y yadm
abbr --add -- ya 'yadm add'
abbr --add -- ys 'yadm status'
abbr --add -- yr 'yadm reset'
abbr --add -- yap 'yadm add -p'
abbr --add -- yp 'yadm push'
abbr --add -- yc 'yadm commit -m'
abbr --add -- yd 'yadm diff'

# adb
abbr adi adb install
abbr add adb devices
abbr ads adb shell
abbr adp adb pull

# pacman
abbr pf pacman --files
abbr ps pacman --sync
abbr pss pacman --sync --search
abbr psi pacman --sync --info
abbr pr pacman --remove
abbr pu pacman --upgrade
abbr pq pacman --query
abbr pqs pacman --query --search
abbr pqi pacman --query --info
abbr pql pacman --query --list

# yay
abbr ysi yay --sync --info

abbr bi "bluetoothctl info | grep -i battery"

# git abbrs
abbr gl git log
abbr gr git reset
abbr gch git checkout
abbr gst git status
abbr gd git diff
abbr gps git push
abbr gpf git push --force-with-lease
abbr gpu git pull
abbr ga git add
abbr gap git add -p
abbr gcs git commit --signoff
abbr gca git commit --amend
# k8s abbrs
abbr kaf kubectl apply -f
abbr kdf kubectl delete -f
abbr kg kubectl get
abbr kgp kubectl get pods
abbr kgd kubectl get da
abbr kgs kubectl get secrettavolume
abbr kd kubectl delete
abbr kds kubectl describe
abbr ke kubectl edit
abbr v virtctl
abbr po podman
abbr k kubectl
# make abbrs
abbr mad make cluster-down
abbr mup make cluster-up
abbr msy make cluster-sync
abbr msc make cluster-sync-cdi
# oc abbrs
# get abbrs
abbr ocg oc get
abbr ocgp oc get pods
abbr ocgd oc get dv
# other abbrs
abbr oce oc edit
abbr ocep oc edit pod
abbr ocd oc delete
abbr ocaf oc apply -f
abbr ocdf oc delete -f
abbr ocdp oc delete pods

# pnpm
set -gx PNPM_HOME "/home/work/.local/share/pnpm"
if not string match -q -- $PNPM_HOME $PATH
    set -gx PATH "$PNPM_HOME" $PATH
end
# pnpm end

# opencode
fish_add_path /home/avneta/.opencode/bin
