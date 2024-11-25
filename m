From: "mgttlinger" <mgttlinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tatl: init at 1.0
Date: Mon, 25 Nov 2024 06:09:52 +0000
Message-ID: <345648.rc1855872866@nixpkgs.nixlore.dev>
In-Reply-To: <345648.rc1824063432@nixpkgs.nixlore.dev>
References: <345648@nixpkgs.nixlore.dev> <345648.rc1824063432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345648#discussion_r1855872866
X-GitHub-Login: mgttlinger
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

More or less. I'm in contact with the author and we are talking about open sourcing TATL which would make this whole package much nicer.
