From: "Redhawk18" <Redhawk18@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edopro: init
Date: Wed, 18 Sep 2024 02:53:53 +0000
Message-ID: <342365.rc1764326514@nixpkgs.nixlore.dev>
In-Reply-To: <342365.rc1764086389@nixpkgs.nixlore.dev>
References: <342365@nixpkgs.nixlore.dev> <342365.rc1764086389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342365#discussion_r1764326514
X-GitHub-Login: Redhawk18
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/edopro/package.nix b/pkgs/by-name/ed/edopro/package.nix
> @@ -0,0 +1,262 @@
> [...]
> +}:
> +let
> +  edopro-version = "40.1.4";
> +
> +  # the assets repo has a font instead
> +  font = "${noto-fonts-cjk-sans}/share/fonts/opentype/noto-cjk/NotoSansCJK-VF.otf.ttc";
> +
> +  covers_url = "";

I added it, but now we need to figure out how to inject the build flag if we use a font.
