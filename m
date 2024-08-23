From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] treewide: adopt packages from Pacman99
Date: Fri, 23 Aug 2024 20:16:37 +0000
Message-ID: <335149.rc1729471321@nixpkgs.nixlore.dev>
In-Reply-To: <335149.patch.3d2b19379492@nixpkgs.nixlore.dev>
References: <335149@nixpkgs.nixlore.dev> <335149.patch.3d2b19379492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335149#discussion_r1729471321
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gm/gmobile/package.nix b/pkgs/by-name/gm/gmobile/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    meson
> +    ninja
> +    pkg-config
> +  ];
> +
> +  buildInputs = [

Please, enable `strictDeps`.
