From: "clemjvdm" <clemjvdm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.pygerber: init at 2.4.2, pytest-lsp: init at 0.4.3
Date: Wed, 27 Nov 2024 08:50:47 +0000
Message-ID: <359437.rc1860233371@nixpkgs.nixlore.dev>
In-Reply-To: <359437.rc1859330084@nixpkgs.nixlore.dev>
References: <359437@nixpkgs.nixlore.dev> <359437.rc1859330084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359437#discussion_r1860233371
X-GitHub-Login: clemjvdm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pygerber/default.nix b/pkgs/development/python-modules/pygerber/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +  drawsvg,
> +  pygments,
> +  shapely,
> +
> +}:
> +
> +let
> +  pillow_10_4 = pillow.overrideAttrs (prev: {

Pygerber currently doesn't work with a version of `pillow` greater than 10.4.

I personally think the version in the variable name increases readability since it shows why we are overriding pillow. But let me know if there is a reason not to include it.
