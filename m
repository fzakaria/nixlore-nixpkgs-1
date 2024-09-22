From: "hzeller" <hzeller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openscad-unstable: 2024-08-17 -> 2024-09-22
Date: Sun, 22 Sep 2024 18:46:07 +0000
Message-ID: <343154.rc1770612555@nixpkgs.nixlore.dev>
In-Reply-To: <343154.rc1767835857@nixpkgs.nixlore.dev>
References: <343154@nixpkgs.nixlore.dev> <343154.rc1767835857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343154#discussion_r1770612555
X-GitHub-Login: hzeller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openscad-unstable/package.nix b/pkgs/by-name/op/openscad-unstable/package.nix
> @@ -119,11 +79,13 @@ clangStdenv.mkDerivation rec {
> [...]
>      gmp
> +    opencsg
>      harfbuzz
>      hidapi
>      lib3mf
>      libspnav
>      libzip
> +    # manifold  after https://github.com/NixOS/nixpkgs/pull/342211 submitted

manifold is merged, now using the system manifold, i.e. `USE_BUILTIN_MANIFOLD=OFF`
