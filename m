From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "stdenv: log build hooks as they run"
Date: Sun, 10 Mar 2024 02:08:33 +0000
Message-ID: <294625.c1987042675@nixpkgs.nixlore.dev>
In-Reply-To: <294625@nixpkgs.nixlore.dev>
References: <294625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294625#issuecomment-1987042675
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please consider instead: `nix-shell --no-build-output`.

https://nixos.org/manual/nix/stable/command-ref/nix-shell.html#use-as-a--interpreter suggests
```
#! /usr/bin/env nix-shell
#! nix-shell -i real-interpreter --packages packages
```
so `--no-build-output` doesn't seem like a viable workaround, unfortunately.
