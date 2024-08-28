From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.scipy: 1.14.0 -> 1.14.1
Date: Wed, 28 Aug 2024 06:10:24 +0000
Message-ID: <336290.rc1734048534@nixpkgs.nixlore.dev>
In-Reply-To: <336290.patch.34123fcafb67@nixpkgs.nixlore.dev>
References: <336290@nixpkgs.nixlore.dev> <336290.patch.34123fcafb67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336290#discussion_r1734048534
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

I also don't think necessarily the instructions tell us to put `tests` inputs after `dependencies` - putting these were they where and adding a title should be enough IMO.
