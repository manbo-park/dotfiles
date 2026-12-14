# ~/.bashrc.d/ssh-zsh.bash — SSH로 접속하면 로그인 셸이 bash여도 zsh로 전환해 .zshrc(starship 등)를 적용한다.
# scp·원격 명령(비대화형)과 접속 후 직접 실행한 bash(비로그인)는 그대로 둔다.
if [[ $- == *i* && -n "$SSH_TTY" ]] && shopt -q login_shell && command -v zsh >/dev/null; then
  SHELL="$(command -v zsh)" exec zsh -l
fi
