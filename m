From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] darwin.libiconv: 50 -> 99 and move to pkgs/by-name
Date: Fri, 26 Apr 2024 19:47:22 +0000
Message-ID: <301354.rc1581470170@nixpkgs.nixlore.dev>
In-Reply-To: <301354.patch.a3d75b1d849e@nixpkgs.nixlore.dev>
References: <301354@nixpkgs.nixlore.dev> <301354.patch.a3d75b1d849e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301354#discussion_r1581470170
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ky/kyua/package.nix b/pkgs/by-name/ky/kyua/package.nix
> @@ -0,0 +1,123 @@
> [...]
> +    autoreconfHook
> +    pkg-config
> +  ];
> +
> +  enableParallelBuilding = true;
> +
> +  env.NIX_CFLAGS_COMPILE =
> +    # UF_NOUNLINK is unsupported on Darwin, but define it anyway. Kyua builds, and the tests pass.

It's not supported on Linux nor Darwin? o.O
