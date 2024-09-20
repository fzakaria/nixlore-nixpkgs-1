From: "pca006132" <pca006132@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openscad-unstable: 2024-08-17 -> 2024-09-22
Date: Fri, 20 Sep 2024 02:32:55 +0000
Message-ID: <343154.rc1767835857@nixpkgs.nixlore.dev>
In-Reply-To: <343154.patch.ec4de830a0dd@nixpkgs.nixlore.dev>
References: <343154@nixpkgs.nixlore.dev> <343154.patch.ec4de830a0dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343154#discussion_r1767835857
X-GitHub-Login: pca006132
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

I'm thinking if we should just wait for that?
