From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.rlax: fix build
Date: Tue, 19 Dec 2023 23:09:35 +0000
Message-ID: <275438.rc1432023552@nixpkgs.nixlore.dev>
In-Reply-To: <275438.patch.30535095d529@nixpkgs.nixlore.dev>
References: <275438@nixpkgs.nixlore.dev> <275438.patch.30535095d529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275438#discussion_r1432023552
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/plotnine/default.nix b/pkgs/development/python-modules/plotnine/default.nix
> @@ -75,6 +80,9 @@ buildPythonPackage rec {
>      "tests/test_facet_labelling.py"
>      "tests/test_coords.py"
>      "tests/test_annotation_logticks.py"
> +
> +    # Linting / formatting: useless as it has nothing to do with the package functionning

does this test fail for some reason? let's default to running more tests rather than fewer, even if they do not seem directly relevant
