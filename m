From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perfect_dark: init at 0-unstable-2025-08-25
Date: Wed, 27 Aug 2025 03:03:58 +0000
Message-ID: <306767.rc2302722857@nixpkgs.nixlore.dev>
In-Reply-To: <306767.patch.cad17194fe73@nixpkgs.nixlore.dev>
References: <306767@nixpkgs.nixlore.dev> <306767.patch.cad17194fe73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306767#discussion_r2302722857
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/perfect_dark/package.nix b/pkgs/by-name/pe/perfect_dark/package.nix
> @@ -0,0 +1,134 @@
> [...]
> +      Supported romIDs are `${lib.generators.toPretty { } roms}`.
> +    '';
> +    homepage = "https://github.com/fgsfdsfgs/perfect_dark/";
> +    license = with lib.licenses; [
> +      # perfect_dark, khrplatform.h, port/fast3d
> +      mit
> +      # tools/mkrom/gzip
> +      gpl3Plus

**suggestion**: Can we un-vendor this? I assume this is just a copied gzip program embedded within the repository.
