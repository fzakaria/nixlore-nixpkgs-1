From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.esper: init at 3.2
Date: Sat, 18 May 2024 10:46:22 +0000
Message-ID: <311759.rc1605752452@nixpkgs.nixlore.dev>
In-Reply-To: <311759.rc1601107501@nixpkgs.nixlore.dev>
References: <311759@nixpkgs.nixlore.dev> <311759.rc1601107501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311759#discussion_r1605752452
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/esper/default.nix b/pkgs/development/python-modules/esper/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +  fetchFromGitHub,
> +  flit-core
> +}:
> +buildPythonPackage rec {
> +  pname = "esper";
> +  version = "3.2";
> +  pyproject = true;
> +

This is what upstream says. Personally I limit new packages to the oldest Python releases which we currently ship to ensure that I don't have to fix issues for older releases and that the tests pass on our Python releases but this is up to the maintainer to decide.
