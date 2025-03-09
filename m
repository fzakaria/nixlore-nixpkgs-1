From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] is-fast: init at 0.1.3
Date: Sun, 09 Mar 2025 17:26:29 +0000
Message-ID: <388004.rc1986375792@nixpkgs.nixlore.dev>
In-Reply-To: <388004.patch.3012179e66b0@nixpkgs.nixlore.dev>
References: <388004@nixpkgs.nixlore.dev> <388004.patch.3012179e66b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388004#discussion_r1986375792
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/is/is-fast/package.nix b/pkgs/by-name/is/is-fast/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +      oniguruma
> +      openssl
> +      sqlite
> +    ]
> +    ++ lib.optionals stdenv.isDarwin [
> +      darwin.apple_sdk.frameworks.Security
> +      darwin.apple_sdk.frameworks.SystemConfiguration
> +    ];

This can be omitted.
