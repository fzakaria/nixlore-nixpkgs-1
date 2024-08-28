From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.scipy: 1.14.0 -> 1.14.1
Date: Wed, 28 Aug 2024 06:15:51 +0000
Message-ID: <336290.rc1734054269@nixpkgs.nixlore.dev>
In-Reply-To: <336290.rc1734048534@nixpkgs.nixlore.dev>
References: <336290@nixpkgs.nixlore.dev> <336290.rc1734048534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336290#discussion_r1734054269
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scipy/default.nix b/pkgs/development/python-modules/scipy/default.nix
> @@ -1,34 +1,41 @@
> [...]
> +
> +  # dependencies
> +  numpy,
> +
> +  # tests
> +  hypothesis,
> +  pytest7CheckHook,
> +  pytest-xdist,

> I agree that this may appear quite annoying but when working on and reviewing PRs, it is very enjoyable to find a consistency and rigor in the code.

OK, I can live with _this_...
