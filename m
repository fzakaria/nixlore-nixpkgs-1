From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to deal with license compliance?
Date: Sat, 07 Feb 2026 21:41:33 +0000
Message-ID: <342570.c3865536166@nixpkgs.nixlore.dev>
In-Reply-To: <342570@nixpkgs.nixlore.dev>
References: <342570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342570#issuecomment-3865536166
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Correct me if I am wrong, but appimages still require patching. Which is by **far** illegal in this instance.
> 
> Quick download, then `appimage-run`, and indeed, duckstation just crashed at game start.
> Details

Maintainer here, was testing the AppImage and works for me using: 

```shell
nix-shell -p appimage-run --command "appimage-run DuckStation-x64.AppImage"
```

nix-info
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.8, NixOS, 26.05 (Yarara), 26.05.20260203.e6eae2e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.3`
 - nixpkgs: `/nix/store/yspm41avnsc4gr8cjamkv0cf10i3spsi-source`
```
