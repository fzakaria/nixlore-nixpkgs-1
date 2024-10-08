From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.imgtool: remove
Date: Tue, 08 Oct 2024 20:57:58 +0000
Message-ID: <347346.rc1792501114@nixpkgs.nixlore.dev>
In-Reply-To: <347346.r2355523827@nixpkgs.nixlore.dev>
References: <347346@nixpkgs.nixlore.dev> <347346.r2355523827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347346#discussion_r1792501114
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/imgtool/package.nix b/pkgs/by-name/im/imgtool/package.nix
> @@ -1,16 +1,6 @@
> [...]
> -  click,
> -  cryptography,
> -  intelhex,
> -  pyyaml,
> -}:
> +{ lib, python3Packages, }:
>  
> +with python3Packages;

```suggestion
```
Nested `with` is a regression.
