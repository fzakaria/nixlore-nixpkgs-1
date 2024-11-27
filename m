From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spiel: init at 0.5.1
Date: Wed, 27 Nov 2024 22:16:47 +0000
Message-ID: <345350.rc1861297438@nixpkgs.nixlore.dev>
In-Reply-To: <345350.patch.4a138241ed49@nixpkgs.nixlore.dev>
References: <345350@nixpkgs.nixlore.dev> <345350.patch.4a138241ed49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345350#discussion_r1861297438
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spiel/package.nix b/pkgs/by-name/sp/spiel/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    hash = "sha256-5Xrc2X14RP0ik4IwB9RA1Uhp2OTjHn2/LT+LN3ZCNoc=";
> +  };
> +
> +  dependencies = with python3Packages; [
> +    poetry-core

I suspect this should be in build-system? Or does it use poetry at runtime?
