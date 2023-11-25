From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] figma-linux: update src.hash
Date: Sat, 25 Nov 2023 14:35:05 +0000
Message-ID: <269000.c1826347716@nixpkgs.nixlore.dev>
In-Reply-To: <269000@nixpkgs.nixlore.dev>
References: <269000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269000#issuecomment-1826347716
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is what I get when switching to the new build.

```nushell
error: hash mismatch in fixed-output derivation '/nix/store/800ngrlqrpi4ya4dwwh0z2xsbxkm73pv-figma-linux_0.11.2_linux_amd64.deb.drv':
         specified: sha256-T5SFcdz5yrInE6+ydJqtstEYF0MvHquRZ7nvlCOVNzE=
            got:    sha256-WKL5RabTUD8xIOUoISyn26NXYrNImKZdjXnTYkXpfkE=
``` 
Any idea why?
