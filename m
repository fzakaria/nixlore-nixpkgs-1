From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Drop nix 2.18
Date: Sat, 30 Nov 2024 09:56:09 +0000
Message-ID: <359215.rc1864193430@nixpkgs.nixlore.dev>
In-Reply-To: <359215.rc1862753086@nixpkgs.nixlore.dev>
References: <359215@nixpkgs.nixlore.dev> <359215.rc1862753086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359215#discussion_r1864193430
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-plugin-pijul/package.nix b/pkgs/by-name/ni/nix-plugin-pijul/package.nix
> @@ -14,7 +14,7 @@
>    nixOverride ? null,
>    nix-plugin-pijul,
>  }:
> -let nix = if nixOverride != null then nixOverride else nixVersions.nix_2_18;
> +let nix = if nixOverride != null then nixOverride else nixVersions.stable;

Merged.
