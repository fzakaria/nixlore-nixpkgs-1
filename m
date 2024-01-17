From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: package swaylock-fancy runtime error on undocumented dependency swaymsg
Date: Wed, 17 Jan 2024 20:12:51 +0000
Message-ID: <281619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/281619
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

### Steps To Reproduce
Steps to reproduce the behavior:
1. don't have sway installed
2. `nix-shell -p swaylock-fancy --run "swaylock-fancy --help"`
3. find run-time error on missing executable `swaymsg`

### Expected behavior
dependencies supplied (e.g. `sway-unwrapped`) or documented

### Screenshots
n/a

### Additional context
n/a

### Notify maintainers

@Ma27

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.0-zen2, NixOS, 24.05 (Uakari), 24.05.20240114.dd5621d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(kiara): `"home-manager"`
 - channels(root): `""`
 - nixpkgs: `/nix/store/dllvbhgw5f584ficlqvqkpb0mjnf4v0s-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/281619
