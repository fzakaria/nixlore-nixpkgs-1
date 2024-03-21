From: "jshcmpbll" <jshcmpbll@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] davinci-resolve: add updateScript
Date: Thu, 21 Mar 2024 18:08:53 +0000
Message-ID: <297627.c2013204775@nixpkgs.nixlore.dev>
In-Reply-To: <297627@nixpkgs.nixlore.dev>
References: <297627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297627#issuecomment-2013204775
X-GitHub-Login: jshcmpbll
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quick test with the latest update to the package so there should be no change:

```
nixos/nixpkgs git:(jc/davinci-updateScript)time nix-shell maintainers/scripts/update.nix --argstr package davinci-resolve

Going to be running update for following packages:
 - davinci-resolve-18.6.6

Press Enter key to continue...

Running update for:
 - davinci-resolve-18.6.6: UPDATING ...
 - davinci-resolve-18.6.6: DONE.

Packages updated!
nix-shell maintainers/scripts/update.nix --argstr package davinci-resolve  3.08s user 1.25s system 71% cpu 6.028 total
```
