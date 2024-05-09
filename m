From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.curl-cffi: init at 0.6.3
Date: Thu, 09 May 2024 17:36:19 +0000
Message-ID: <309401.rc1595770568@nixpkgs.nixlore.dev>
In-Reply-To: <309401.rc1594127253@nixpkgs.nixlore.dev>
References: <309401@nixpkgs.nixlore.dev> <309401.rc1594127253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309401#discussion_r1595770568
X-GitHub-Login: lilyinstarlight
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

Follow-up PR, if you were curious: #310386
