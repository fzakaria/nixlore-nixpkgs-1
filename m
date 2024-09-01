From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.pythonqwt: init at 0.12.7
Date: Sun, 01 Sep 2024 07:24:56 +0000
Message-ID: <327446.rc1739993764@nixpkgs.nixlore.dev>
In-Reply-To: <327446.patch.97fb6ff0a657@nixpkgs.nixlore.dev>
References: <327446@nixpkgs.nixlore.dev> <327446.patch.97fb6ff0a657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327446#discussion_r1739993764
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/plotpy/default.nix b/pkgs/development/python-modules/plotpy/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "PlotPyStack";
> +    repo = "PlotPy";
> +    rev = "v${version}";
> +    hash = "sha256-/TV5JfnrG/lxtoUFoHjxL7+iw1/x1gVlfohS3tUipRk=";
> +  };
> +
> +  nativeBuildInputs = [

build-system
