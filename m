From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edopro: init
Date: Mon, 21 Oct 2024 23:58:56 +0000
Message-ID: <342365.rc1809672677@nixpkgs.nixlore.dev>
In-Reply-To: <342365.rc1809636413@nixpkgs.nixlore.dev>
References: <342365@nixpkgs.nixlore.dev> <342365.rc1809636413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342365#discussion_r1809672677
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/edopro/package.nix b/pkgs/by-name/ed/edopro/package.nix
> @@ -0,0 +1,320 @@
> [...]
> +      url = "https://github.com/ProjectIgnis/edopro-assets/releases/download/${deps.edopro-version}/ProjectIgnis-EDOPro-${deps.edopro-version}-linux.tar.gz";
> +      sha256 = deps.assets-hash;
> +    };
> +  };
> +
> +  irrlicht-edopro = stdenv.mkDerivation {
> +    pname = "irrlicht-edopro";
> +    version = "1.9-custom";

`1.9.0` doesn't name a specific rev either. The version is inherited from upstream Irrlicht, where it's been used as the "upcoming next minor release" for [years](https://github.com/edo9300/irrlicht1-8-4/commit/e09232760b3a1fa03d29a1d8f57c1597a0df6920#diff-a502ca260b30aa4885dd4fbe3e7a44bb1bdc0857e778580aba040c8705aaf924).
