From: "onnimonni" <onnimonni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] age-plugin-se: init at 0.1.4
Date: Wed, 12 Mar 2025 14:25:58 +0000
Message-ID: <382902.c2718078826@nixpkgs.nixlore.dev>
In-Reply-To: <382902@nixpkgs.nixlore.dev>
References: <382902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382902#issuecomment-2718078826
X-GitHub-Login: onnimonni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is my first contribution and it's not clear how to reproduce your errors. Which commands are you running? On which platform? (this software is only useful on MacOS).

For me it seems to build just fine using MacOS:
```
$ sw_vers
ProductName:		macOS
ProductVersion:		15.3.1
BuildVersion:		24D70
$ cd nixpkgs
$ gh pr checkout 382902
$ nix-build -A age-plugin-se
/nix/store/sh9fj121z7prn4izbl1k2gndjs5v4l2r-age-plugin-se-0.1.4
$ /nix/store/sh9fj121z7prn4izbl1k2gndjs5v4l2r-age-plugin-se-0.1.4/bin/age-plugin-se --help                                                                      add-age-plugin-se
Usage:
  age-plugin-se keygen [-o OUTPUT] [--access-control ACCESS_CONTROL]
  age-plugin-se recipients [-o OUTPUT] [-i INPUT]
...
```
