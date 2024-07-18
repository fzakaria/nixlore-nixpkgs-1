From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] python312Packages.mpi4py: 3.1.6 -> 3.1.6-unstable-2024-07-08; rewrite
Date: Thu, 18 Jul 2024 11:57:32 +0000
Message-ID: <327444.rc1682713779@nixpkgs.nixlore.dev>
In-Reply-To: <327444.patch.a75a635ecae2@nixpkgs.nixlore.dev>
References: <327444@nixpkgs.nixlore.dev> <327444.patch.a75a635ecae2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327444#discussion_r1682713779
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aplpy/default.nix b/pkgs/development/python-modules/aplpy/default.nix
> @@ -81,5 +81,7 @@ buildPythonPackage rec {
>      homepage = "http://aplpy.github.io";
>      license = licenses.mit;
>      maintainers = with maintainers; [ smaret ];
> +    # Tests fail

We should at least mention what tests. If only a small fraction fails we usually just ignore that test to not make the package unavilable.
