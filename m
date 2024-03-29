From: "Nichlas" <Nichlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: jotta-cli: missing run_jottad command
Date: Fri, 29 Mar 2024 19:23:22 +0000
Message-ID: <300063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300063
X-GitHub-Login: Nichlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

After installing the jotta-cli package it is not possible to start the application because the required `run_jottad` command is not available.

### Steps To Reproduce
Steps to reproduce the behavior:
install jotta-cli

run_jottad (as user)

### Expected behavior

Expected is that run_jottad is executed and initialises jotta-cli for the user.

### Notify maintainers

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.22, NixOS, 24.05 (Uakari), 24.05pre603596.2726f127c15a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/300063
