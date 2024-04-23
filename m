From: "ErinaInit" <ErinaInit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: sage (actually its sage-test)
Date: Tue, 23 Apr 2024 15:16:52 +0000
Message-ID: <306309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306309
X-GitHub-Login: ErinaInit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build sage
2. receive a build failure with sage-test

### Build log

[logfile](https://dpaste.com/EQYDSZY2Q)


### Metadata

I have to note that I use flakes to manage the nixos config.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.28, NixOS, 24.05 (Uakari), 24.05.20240421.6143fc5`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `/nix/store/cc0ribc27c349w1v2anrby7z8kigy5pq-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/306309
