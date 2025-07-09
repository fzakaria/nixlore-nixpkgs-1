From: "Bohreromir" <Bohreromir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] artisan: build from source
Date: Wed, 09 Jul 2025 19:10:35 +0000
Message-ID: <405028.rc2195792091@nixpkgs.nixlore.dev>
In-Reply-To: <405028.rc2097320053@nixpkgs.nixlore.dev>
References: <405028@nixpkgs.nixlore.dev> <405028.rc2097320053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405028#discussion_r2195792091
X-GitHub-Login: Bohreromir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/artisan/package.nix b/pkgs/by-name/ar/artisan/package.nix
> @@ -1,28 +1,145 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "sha256-IHaUeAlNVOrVbb376zvicm+Twwh1Yx54BFTEMt0MHm4=";
> +  };
> +
> +  nativeBuildInputs = [
> +    makeWrapper
> +    wrapGAppsHook4
> +    wrapQtAppsHook

I hope my changes reflect what you meant...
