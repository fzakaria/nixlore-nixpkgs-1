From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tatl: init at 1.0
Date: Thu, 31 Oct 2024 08:25:33 +0000
Message-ID: <345648.rc1824063432@nixpkgs.nixlore.dev>
In-Reply-To: <345648.patch.92cf95af709e@nixpkgs.nixlore.dev>
References: <345648@nixpkgs.nixlore.dev> <345648.patch.92cf95af709e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345648#discussion_r1824063432
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tatl/package.nix b/pkgs/by-name/ta/tatl/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  fetchzip,
> +}:
> +
> +stdenv.mkDerivation {
> +  name = "TATL*";
> +  version = "20241001"; # They have no version number so using the time of writing this package as version.
> +  src = fetchzip {
> +    url = "https://atila.ibisc.univ-evry.fr/tableau_ATL_star/bin/tatl_star.tar.gz";

If they update the package without changing the URL, you need to use an archived copy. Unfortunately the wayback machine currently doesn't accept new archives.
