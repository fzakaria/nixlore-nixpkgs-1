From: "wulpine" <wulpine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python312Packages.ossapi: init at 5.2.1
Date: Thu, 19 Jun 2025 12:22:54 +0000
Message-ID: <412122.rc2156891752@nixpkgs.nixlore.dev>
In-Reply-To: <412122.rc2156859307@nixpkgs.nixlore.dev>
References: <412122@nixpkgs.nixlore.dev> <412122.rc2156859307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412122#discussion_r2156891752
X-GitHub-Login: wulpine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/typing-utils/default.nix b/pkgs/development/python-modules/typing-utils/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  };
> +
> +  build-system = [ setuptools ];
> +
> +  optional-dependencies = {
> +    test = [ pytest ];
> +  };
> +

Good to know, thanks! Removed `dev` optional dependencies in `osrparse` as well.
