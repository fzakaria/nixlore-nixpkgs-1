From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/76] python3.pkgs.pythonRuntimeDepsCheckHook: init
Date: Fri, 01 Dec 2023 15:44:16 +0000
Message-ID: <270457.rc1412266326@nixpkgs.nixlore.dev>
In-Reply-To: <270457.patch.9268ad3c966a@nixpkgs.nixlore.dev>
References: <270457@nixpkgs.nixlore.dev> <270457.patch.9268ad3c966a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270457#discussion_r1412266326
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/packaging/default.nix b/pkgs/development/python-modules/packaging/default.nix
> @@ -29,18 +33,27 @@ let
> [...]
> +      changelog = "https://github.com/pypa/packaging/blob/${version}/CHANGELOG.rst";
>        description = "Core utilities for Python packages";
> -      homepage = "https://github.com/pypa/packaging";
> +      downloadPage = "https://github.com/pypa/packaging";
> +      homepage = "https://packaging.pypa.io/";
>        license = with licenses; [ bsd2 asl20 ];
> -      maintainers = with maintainers; [ bennofs ];
> +      maintainers = teams.python.members ++ (with maintainers; [ bennofs ]);

@bennofs I don't think you would mind, if we drop you here, do you?
