From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pypy{27,310}: 7.3.12 -> 7.3.17
Date: Tue, 07 Jan 2025 19:46:19 +0000
Message-ID: <370527.c2576098675@nixpkgs.nixlore.dev>
In-Reply-To: <370527@nixpkgs.nixlore.dev>
References: <370527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370527#issuecomment-2576098675
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `nixpkgs-unstable` channel is still blocked, as the channel-critical job won't even evaluate.  Example:
```
$ nix-instantiate pkgs/top-level/release.nix -A nixpkgs-manual.x86_64-linux
[..]
error: pypy 3.9 has been removed, use pypy 3.10 instead
```
