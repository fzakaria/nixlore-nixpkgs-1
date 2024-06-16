From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services/lprint: Initial lprint service
Date: Sun, 16 Jun 2024 01:38:58 +0000
Message-ID: <317475.rc1641591795@nixpkgs.nixlore.dev>
In-Reply-To: <317475.patch.386e676524c0@nixpkgs.nixlore.dev>
References: <317475@nixpkgs.nixlore.dev> <317475.patch.386e676524c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317475#discussion_r1641591795
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/printing/lprint.nix b/nixos/modules/services/printing/lprint.nix
> @@ -0,0 +1,520 @@
> [...]
> +, lib
> +, pkgs
> +, ...
> +}:
> +
> +let
> +  magicUUID = "urn:uuid:4bd2d7e2-31d0-37d4-4399-08db6a587dd3"; # Arbitrary UUID, must remain constant
> +  types = lib.types;

```suggestion
  inherit (lib) types;
```
