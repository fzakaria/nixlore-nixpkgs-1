From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nanoneigenpy: init at 0.3.0
Date: Fri, 20 Jun 2025 13:02:18 +0000
Message-ID: <395016.rc2158915297@nixpkgs.nixlore.dev>
In-Reply-To: <395016.rc2158728411@nixpkgs.nixlore.dev>
References: <395016@nixpkgs.nixlore.dev> <395016.rc2158728411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395016#discussion_r2158915297
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nanoeigenpy/default.nix b/pkgs/development/python-modules/nanoeigenpy/default.nix
> @@ -0,0 +1,100 @@
> [...]
> +    # https://gitlab.com/libeigen/eigen/-/merge_requests/856
> +    # which is not in the current eigen v3.4.0-unstable-2022-05-19
> +    # (lib.cmakeBool "BUILD_WITH_ACCELERATE_SUPPORT" stdenv.hostPlatform.isDarwin)
> +  ];
> +
> +  strictDeps = true;
> +
> +  nativeBuildInputs = [

https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/interpreters/python/mk-python-derivation.nix#L139

There is no PEP-517 involved here
