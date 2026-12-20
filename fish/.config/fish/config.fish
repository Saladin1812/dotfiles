if status is-interactive
    # Commands to run in interactive sessions can go here
end

# Custom fish greeting / prompt
set fish_greeting
set fish_prompt

# Terminal productivity
starship init fish | source
zoxide init --cmd cd fish | source

# Aliases
alias ls="lsd"
alias nv="nvim"

# Homebrew development libraries
if command -q brew
    set -gx PKG_CONFIG_PATH \
        (brew --prefix)/lib/pkgconfig \
        (brew --prefix)/share/pkgconfig \
        (brew --prefix systemd)/lib/pkgconfig \
        $PKG_CONFIG_PATH

    set -gx DOTNET_ROOT (brew --prefix dotnet)/libexec
end
