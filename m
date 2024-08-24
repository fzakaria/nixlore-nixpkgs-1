From: "sgiath" <sgiath@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RNS python package does not recognize dependencies
Date: Sat, 24 Aug 2024 17:39:06 +0000
Message-ID: <336766.c2308467271@nixpkgs.nixlore.dev>
In-Reply-To: <336766@nixpkgs.nixlore.dev>
References: <336766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336766#issuecomment-2308467271
X-GitHub-Login: sgiath
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could probably replace it with something like this? (taken from [wiki](https://nixos.wiki/wiki/Nix-shell_shebang#Python))

```shell
#! /usr/bin/env nix-shell 
#! nix-shell -i python3 -p python3Packages.pyserial
```

Not sure if there are other dependencies that are needed or how to patch the code (I am so far only user of NixOS)
