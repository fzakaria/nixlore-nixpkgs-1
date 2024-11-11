From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.uarray: unbreak, use new build system, adopt
Date: Mon, 11 Nov 2024 23:45:46 +0000
Message-ID: <354604.rc1837313289@nixpkgs.nixlore.dev>
In-Reply-To: <354604.rc1835555408@nixpkgs.nixlore.dev>
References: <354604@nixpkgs.nixlore.dev> <354604.rc1835555408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354604#discussion_r1837313289
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/uarray/default.nix b/pkgs/development/python-modules/uarray/default.nix
> @@ -58,6 +65,6 @@ buildPythonPackage rec {
>      description = "Universal array library";
>      homepage = "https://github.com/Quansight-Labs/uarray";
>      license = licenses.bsd0;
> -    maintainers = [ ];
> +    maintainers = [ pbsds ];

i really should have a `meta` check pre-commit hook
