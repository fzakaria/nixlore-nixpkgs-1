From: "LamprosPitsillos" <LamprosPitsillos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: neovim
Date: Sat, 04 Nov 2023 19:53:48 +0000
Message-ID: <265510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/265510
X-GitHub-Login: LamprosPitsillos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build neovim stable with home manager

### Build log

```
error: builder for '/nix/store/03x0cw2xpkc5gy32hfcz6mg4kbms39n3-neovim-0.9.4.drv' failed with exit code 1;
       last 1 log lines:
       > /nix/store/y7kq9vcgrgs5rbngzcfd2y6hawcpzfgw-make-shell-wrapper-hook/nix-support/setup-hook: line 115: /nix/store/8nk23d9y2hzpcpmv3lmvb53f59wxb1gr-neovim-0.9.4/bin/nvim-python3: Permission denied
       For full logs, run 'nix log /nix/store/03x0cw2xpkc5gy32hfcz6mg4kbms39n3-neovim-0.9.4.drv'.
error: 1 dependencies of derivation '/nix/store/2l8viixh935n8iaq2giicq8rzcfbcs0k-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/nnr2zbwjx8zbwjs28krf9davwxsxxqbx-home-manager-generation.drv' failed to build
```

### Additional context

https://github.com/LamprosPitsillos/nixos-config/blob/main/home-manager/programs/nvim/nvim.nix
The whole config
https://github.com/LamprosPitsillos/nixos-config
### Notify maintainers
@manveru @rvolosatovs 

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
❯ nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.60, NixOS, 23.11 (Tapir), 23.11.20231102.fa804ed`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.1`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/265510
