From: "TLATER" <TLATER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edopro: init
Date: Wed, 18 Sep 2024 11:17:47 +0000
Message-ID: <342365.rc1764871848@nixpkgs.nixlore.dev>
In-Reply-To: <342365.rc1764066705@nixpkgs.nixlore.dev>
References: <342365@nixpkgs.nixlore.dev> <342365.rc1764066705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342365#discussion_r1764871848
X-GitHub-Login: TLATER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/edopro/package.nix b/pkgs/by-name/ed/edopro/package.nix
> @@ -0,0 +1,262 @@
> [...]
> +  edopro-version = "40.1.4";
> +
> +  # the assets repo has a font instead
> +  font = "${noto-fonts-cjk-sans}/share/fonts/opentype/noto-cjk/NotoSansCJK-VF.otf.ttc";
> +
> +  covers_url = "";
> +  fields_url = "";
> +  pics_url = "http://images.ygoprodeck.com/images/cards/{}.jpg";

Let's add something about the URL format and the fact this can also be configured in `system.conf` so you don't need to rebuild the package just to change rhe download url?
