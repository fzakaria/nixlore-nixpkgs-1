From: "itslychee" <itslychee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fcitx5-rose-pine
Date: Fri, 01 Mar 2024 02:28:38 +0000
Message-ID: <292478.rc1508410930@nixpkgs.nixlore.dev>
In-Reply-To: <292478.patch.66a244df2b26@nixpkgs.nixlore.dev>
References: <292478@nixpkgs.nixlore.dev> <292478.patch.66a244df2b26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292478#discussion_r1508410930
X-GitHub-Login: itslychee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fc/fcitx5-rose-pine/package.nix b/pkgs/by-name/fc/fcitx5-rose-pine/package.nix
> @@ -0,0 +1,33 @@
> [...]
> +  pname = "fcitx5-rose-pine";
> +  version = "unstable-2024-03-01";
> +
> +  src = fetchFromGitHub {
> +    owner = "rose-pine";
> +    repo = "fcitx5";
> +    rev = "148de09929c2e2f948376bb23bc25d72006403bc";
> +    sha256 = "0gywb8ykb2j3zyr20w1mc3f5xfw2aw4v9b821d55w36ja753k52a";

Prefer using `hash` here instead of `sha256` here.
