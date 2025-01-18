From: "cything" <cything@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] lact: 0.6.0 -> 0.7.4
Date: Sat, 18 Jan 2025 11:13:00 +0000
Message-ID: <374771.rc1921046023@nixpkgs.nixlore.dev>
In-Reply-To: <374771.patch.afb5559dbfca@nixpkgs.nixlore.dev>
References: <374771@nixpkgs.nixlore.dev> <374771.patch.afb5559dbfca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374771#discussion_r1921046023
X-GitHub-Login: cything
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lact/package.nix b/pkgs/by-name/la/lact/package.nix
> @@ -11,26 +11,29 @@
> [...]
>    src = fetchFromGitHub {
>      owner = "ilya-zlobintsev";
>      repo = "LACT";
>      rev = "v${version}";
> -    hash = "sha256-goNwLtVjNY3O/BhFrCcM3X11dtM34XgfHL6bh+YFoIY=";
> +    hash = "sha256-9Enht9bwvk1jHYHRDPSUtwRxPGbPlU3V0hv0CuCOCls=";
>    };
> +  passthru.updateScript = nix-update-script { };

done! thanks for pointing out :)
