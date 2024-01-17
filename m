From: "oomfiee" <oomfiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bug: mpvScripts.uosc doesnt respect uosc.conf
Date: Wed, 17 Jan 2024 18:55:38 +0000
Message-ID: <281597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281597
X-GitHub-Login: oomfiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
uosc doesnt use uosc.conf file if found

### Steps To Reproduce
Steps to reproduce the behavior:
1. install mpvScripts.uosc
2. create folders that are named scripts and (inside of the scripts folder) script-opts inside of config folder of mpv 
3. place a modifed uosc.conf

### Expected behavior
uosc should use the config file if found

### Additional context
uosc.conf is the only way for users to modify [uosc](https://github.com/tomasklaen/uosc#options)

### Metadata
░▒▓oomfie@meow ~  nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.0, NixOS, 24.05 (Uakari), 24.05.20240116.f032654`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/281597
