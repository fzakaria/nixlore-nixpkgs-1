From: "rob-mur" <rob-mur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: Darktable 4.8.1
Date: Wed, 31 Jul 2024 14:40:05 +0000
Message-ID: <331311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331311
X-GitHub-Login: rob-mur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build darktable 4.8.1 on unstable using x86-linux system

### Build log

```
[gist link](gist.github.com/rob-mur/85b860753f0abe41098fc5fa5bcba51e) as log is large
```

### Additional context

None

### Notify maintainers

@flosse 
@mrVanDalo 
@paperdigits 
@freyacodes 

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.10.1, NixOS, 24.11 (Vicuna), 24.11.20240727.b73c222`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/nix/store/qxf6anli54ij0q1sdlnlgx9hyl658a4v-source`


```

---

---
GitHub: https://github.com/NixOS/nixpkgs/issues/331311
