From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ren-find: init at 0-unstable-2024-01-11
Date: Mon, 11 Mar 2024 05:59:57 +0000
Message-ID: <294894.rc1519190212@nixpkgs.nixlore.dev>
In-Reply-To: <294894.patch.69cf89d97edd@nixpkgs.nixlore.dev>
References: <294894@nixpkgs.nixlore.dev> <294894.patch.69cf89d97edd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294894#discussion_r1519190212
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/ren-find/package.nix b/pkgs/by-name/re/ren-find/package.nix
> @@ -0,0 +1,26 @@
> [...]
> +    repo = "ren-find";
> +    rev = "50c40172e354caffee48932266edd7c7a76a20f";
> +    hash = "sha256-zVIt6Xp+Mvym6gySvHIZJt1QgzKVP/wbTGTubWk6kzI=";
> +  };
> +
> +  cargoHash = "sha256-pUy8850v4m9P5OuL15qxmDDQYYyae9HFXRbg3b4f3Lw=";
> +
> +  meta = with lib; {

This with lib can be removed.
