From: "samueltardieu" <samueltardieu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] noto-fonts-cjk-serif-static: init at Serif2.003
Date: Sun, 27 Oct 2024 01:18:30 +0000
Message-ID: <351316.rc1817959919@nixpkgs.nixlore.dev>
In-Reply-To: <351316.rc1817888053@nixpkgs.nixlore.dev>
References: <351316@nixpkgs.nixlore.dev> <351316.rc1817888053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351316#discussion_r1817959919
X-GitHub-Login: samueltardieu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/noto-fonts-cjk-serif/package.nix b/pkgs/by-name/no/noto-fonts-cjk-serif/package.nix
> @@ -3,23 +3,44 @@
> [...]
> +        variable = fetchFromGitHub {
> +          owner = "notofonts";
> +          repo = "noto-cjk";
> +          rev = "Serif${version}";
> +          hash = "sha256-E+Ic7XhomI6cUa+q77gQvMlaLvy+vgTq4NJ58/nPZtk=";
> +          sparseCheckout = [ "Serif/Variable/OTC" ];
> +        };
> +      };

Only the ones building from source, and not by much, then users would get just the right results from the cache.
