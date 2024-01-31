From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ruff: 0.1.13 -> 0.1.15
Date: Wed, 31 Jan 2024 21:25:02 +0000
Message-ID: <282358.rc1473482973@nixpkgs.nixlore.dev>
In-Reply-To: <282358.rc1473407721@nixpkgs.nixlore.dev>
References: <282358@nixpkgs.nixlore.dev> <282358.rc1473407721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282358#discussion_r1473482973
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydantic-settings/default.nix b/pkgs/development/python-modules/pydantic-settings/default.nix
> @@ -50,11 +50,20 @@ buildPythonPackage rec {
>      export HOME=$TMPDIR
>    '';
>  
> +  # ruff is a transiant dependency of pytest-examples which is required to run the tests.

Done !
