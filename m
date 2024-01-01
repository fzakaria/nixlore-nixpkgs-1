From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3.pkgs.pysqlite3: init at 0.5.2
Date: Mon, 01 Jan 2024 17:49:00 +0000
Message-ID: <278003.c1873417155@nixpkgs.nixlore.dev>
In-Reply-To: <278003@nixpkgs.nixlore.dev>
References: <278003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278003#issuecomment-1873417155
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think RFC140 is there yet. You need to add `callPackage` into https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/python-packages.nix. Try to keep sorta-alphabetic, although it is already a mess.
> 
> And commit subject/PR title will be `python3.pkgs.pysqlite3: init at 0.5.2`. Tooling, including `nixpkgs-review` is using commit subject as guidance on what to build/rebuild.

Fixed

> Result of `nixpkgs-review pr 278003` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

I tested on my x86_64-linux and it works correctly. Which output did you get?
