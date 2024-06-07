From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Make NixOS/nixpkgs Flake pure
Date: Fri, 07 Jun 2024 04:22:09 +0000
Message-ID: <317772.c2153899030@nixpkgs.nixlore.dev>
In-Reply-To: <317772@nixpkgs.nixlore.dev>
References: <317772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317772#issuecomment-2153899030
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Gotta sleep now, but please also test
> 
> ```
> $ nix-build lib/tests/release.nix
> ```
> 
> I can't run it myself right now, but I suspect it's broken, and CI wouldn't catch that.

It very much so is:
```
error: pkgs.lib accessed, but the lib tests should use nixpkgs' lib path directly!
```
