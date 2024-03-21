From: "NovaViper" <NovaViper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: tmuxp
Date: Thu, 21 Mar 2024 16:42:37 +0000
Message-ID: <297760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297760
X-GitHub-Login: NovaViper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *tmuxp*

### Build log
```
tmuxp>   - libtmux<0.32.0,>=0.31.0 not satisfied by version 0.32.0
error: builder for '/nix/store/48sv2gpilrvr098szrssjf43mwnfai6x-tmuxp-1.39.0.drv' failed with exit code 1;
       last 10 log lines:
       > Creating a wheel...
       > * Getting build dependencies for wheel...
       > * Building wheel...
       > Successfully built tmuxp-1.39.0-py3-none-any.whl
       > Finished creating a wheel...
       > Finished executing pypaBuildPhase
       > Running phase: pythonRuntimeDepsCheckHook
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for tmuxp-1.39.0-py3-none-any.whl
       >   - libtmux<0.32.0,>=0.31.0 not satisfied by version 0.32.0
       For full logs, run 'nix log /nix/store/48sv2gpilrvr098szrssjf43mwnfai6x-tmuxp-1.39.0.drv'.
copying path '/nix/store/g6snzc8jdiyjd2v9nhlg3c6ihizrqf3l-xkill-1.0.6' from 'https://cache.nixos.org'
copying path '/nix/store/byvlsd1c5zyzxdywc9wqpa7xxlq56nrg-xkeyboard-config-2.41' from 'https://cache.nixos.org'
copying path '/nix/store/0zpnmb0swpkz6bhvc49hkf4yw7hk9p4w-xkeyboard-config-2.41' from 'https://cache.nixos.org'
copying path '/nix/store/7wxbcfkawwp8ql0n5caf817j51ssvv4m-xl2tpd-1.3.18' from 'https://cache.nixos.org'
copying path '/nix/store/mbasbfmzhvzcnv605sp0daaf4q5hhq80-xlsclients-1.1.5' from 'https://cache.nixos.org'
copying path '/nix/store/67n916xpbam6vvwq4wbls5y0lz005wkq-xorgproto-2023.2' from 'https://cache.nixos.org'
copying path '/nix/store/lxh6hd4frmwaps6cgjglm1mysrda7csn-xprop-1.2.7' from 'https://cache.nixos.org'
copying path '/nix/store/bmz8iqjv5azfi08vcgkkr1nij0d2qklb-xrandr-1.5.2' from 'https://cache.nixos.org'
error: 1 dependencies of derivation '/nix/store/8br1wrga7d54s7kj91v7brll7mgkf6zv-hm_.configzsh.zshrc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/46pdips61r5raah3is5q6xcrmvdfwa94-home-manager-path.drv' failed to build
error: 1 dependencies of derivation '/nix/store/pj7ffcq9ff04bxvavpqh5vcvnnn4cz4h-home-manager-generation.drv' failed to build
error: 1 dependencies of derivation '/nix/store/4jrx0s1azy23z64xh64c728g6k7dfc65-unit-home-manager-novaviper.service.drv' failed to build
copying path '/nix/store/1z0j6cs680m9zms4bgag01k02cd3v24j-xrdb-1.2.2' from 'https://cache.nixos.org'
error: 1 dependencies of derivation '/nix/store/ay08x7rdh51073860gl9w9gpi6w2bdi7-system-units.drv' failed to build
error: 1 dependencies of derivation '/nix/store/w62qbdvc324p7y64f1r82q0pjn8v0f3m-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/22hhlvhkriasn8yziwga8r2sh8admxl8-nixos-system-yoganova-24.05.20240321.20f77aa.drv' failed to build
```
### Additional context
N/A

### Notify maintainers
@peterhoeg
@otavio

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.1, NixOS, 24.05 (Uakari), 24.05.20240321.20f77aa`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/7ay2dd0w41iqvrnkx19v4vf4f5kkxvc2-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/297760
