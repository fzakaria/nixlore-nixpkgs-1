From: "chuangzhu" <chuangzhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.curl-cffi: init at 0.6.3
Date: Thu, 09 May 2024 05:59:46 +0000
Message-ID: <309401.rc1595002377@nixpkgs.nixlore.dev>
In-Reply-To: <309401.rc1594127253@nixpkgs.nixlore.dev>
References: <309401@nixpkgs.nixlore.dev> <309401.rc1594127253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309401#discussion_r1595002377
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/curl-cffi/default.nix b/pkgs/development/python-modules/curl-cffi/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  format = "pyproject";
> +  build-system = [
> +    setuptools
> +  ];
> +
> +  nativeBuildInputs = [
> +    cffi
> +  ];

Cffi is used in build script so I guess it's needed for cross-compilation, though I haven't tested whether it works in a cross build yet
