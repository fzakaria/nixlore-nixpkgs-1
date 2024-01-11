From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "nixVersions.stable: 2.18.1 -> 2.19.2"
Date: Thu, 11 Jan 2024 21:59:38 +0000
Message-ID: <280324.c1888035470@nixpkgs.nixlore.dev>
In-Reply-To: <280324@nixpkgs.nixlore.dev>
References: <280324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/280324#issuecomment-1888035470
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you mean this failure?
>
> ```
>  ➜ command nix-build -A nixosTests.misc
> error:
>        … while evaluating the attribute 'drvPath'
> 
>          at /home/user/src/nixpkgs/lib/customisation.nix:267:7:
> 
>           266|     in commonAttrs // {
>           267|       drvPath = assert condition; drv.drvPath;
>              |       ^
>           268|       outPath = assert condition; drv.outPath;
> 
>        … while calling the 'derivationStrict' builtin
> 
>          at /builtin/derivation.nix:9:12: (source not available)
> 
>        (stack trace truncated; use '--show-trace' to show the full trace)
> 
>        error: cannot coerce a function to a string: <LAMBDA>
> ```
No.
