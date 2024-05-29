From: "lomenzel" <lomenzel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: libidn2
Date: Wed, 29 May 2024 23:31:51 +0000
Message-ID: <315742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315742
X-GitHub-Login: lomenzel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. enable programs.steam

### Build log

```
error: builder for '/nix/store/vscv4yqqm99f379v2icqjy3z24frjbfq-libidn2-2.3.7.drv' failed with exit code 1;
       last 1 log lines:
       > error: executing '/nix/store/3c54hwp1zji0h8yl66860cp8zp2vsrzv-bash-5.2p26/bin/bash': No such file or directory
       For full logs, run 'nix log /nix/store/vscv4yqqm99f379v2icqjy3z24frjbfq-libidn2-2.3.7.drv'.
```

### Additional context
happens on master and on nixos-unstable

### Notify maintainers

@jagajaga
@jonringer
### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
leonard@desktop: /home/leonard/.config/nix-config git:(master) 
➜   nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.1, NixOS, 24.11 (Vicuña), 24.11.20240527.9ca3f64`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/store/b2xy0gk6sd3fc8zamarfzach5f3wpkvi-source`
```
```console
leonard@laptop: /home/leonard  
➜   nix-shell -p nix-info --run "nix-info -m"                      
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.1, NixOS, 24.11 (Vicuña), 24.11.20240524.bfb7a88`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(leonard): `""`
 - channels(root): `"nixos-23.11, nixpkgs-unstable"`
 - nixpkgs: `/nix/store/z71lmgd0ydfnax1b13zbrls5idf1y7ak-source`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/315742
