From: "jfvillablanca" <jfvillablanca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wait4x: 2.13.0 -> 2.14.0
Date: Sat, 27 Jan 2024 05:08:13 +0000
Message-ID: <283755.c1912997286@nixpkgs.nixlore.dev>
In-Reply-To: <283755@nixpkgs.nixlore.dev>
References: <283755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283755#issuecomment-1912997286
X-GitHub-Login: jfvillablanca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds ok
```
❯ ./result/bin/wait4x version
Version:           v2.14.0
Go version:        go1.21.5
Git commit:        5d7e0399b66d3540f7acc513b4f20596087b6090
Built:             1970-01-01T00:00:00Z
OS/Arch:           linux/amd64

❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.64, NixOS, 24.05 (Uakari), 24.05.20231201.91050ea`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
