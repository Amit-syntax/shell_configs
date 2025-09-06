

if status is-interactive
    # Commands to run in interactive sessions can go here
end
set -x NVM_DIR "$HOME/.config/nvm"

function fish_prompt
    # First line: username@hostname, current directory, and time
    set -l user_host (set_color yellow)$USER@(hostname)
    set -l current_dir (set_color blue)(prompt_pwd)
    set -l current_time (set_color cyan)(date "+%H:%M:%S")
    echo -e "$user_host $current_dir $current_time"

    # Second line: Git branch and prompt symbol
    set -l git_branch (git branch --show-current 2>/dev/null)
    if test -n "$git_branch"
        echo -e (set_color green)"($git_branch) \$ "
    else
        echo -e "\$ "
    end
end


