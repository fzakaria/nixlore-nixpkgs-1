From: "DrTeagle" <DrTeagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixoS fails to boot at stage 1
Date: Thu, 18 Apr 2024 20:43:08 +0000
Message-ID: <305136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305136
X-GitHub-Login: DrTeagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After adding the following packages all at once(probably wasnt the best idea) to my configuration.nix I can run sudo nixos-rebuild switch but it fails to boot on a reboot:
gitAndTools.gitFull
tmux
pstree
nodejs
cmake
gnumake
ripgrep
lazygit
zoxide
eza
python3
rustup
rustc
cargo
firefox
neovim
vim
wget
curl
zsh
unzip
gcc
clang
zathura
xdotool
thunderbird
nerdfonts

### Steps To Reproduce
Steps to reproduce the behavior:
1. clean install of nixos on Vmware with the provided packages above
2. run sudo nixos-rebuild
3. reboot
4. problem appears

### Expected behavior
for NixOS to boot without issues

### Screenshots
here is a screenshot of the error in question
![Screenshot 2024-04-18 153915](https://github.com/NixOS/nixpkgs/assets/65212972/14f04974-80d8-45d7-8f19-630ef8d26d93)

### Additional context
I have tried removing all  packages from the user space and the enviroment space and the issue persists. I can provide the entirety of the current configuration.nix if needed.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
I am unable to run the command at the latest generation as it wont boot but here is a screenshot of the output of the last generation that will boot(since copy and paste is not working from guest to host)
![Screenshot 2024-04-18 153535](https://github.com/NixOS/nixpkgs/assets/65212972/c7e824af-2e94-4c39-82e2-5144e2421184)
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"

```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/305136
