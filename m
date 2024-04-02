From: "eopb" <eopb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-information: init at 0.4.2
Date: Tue, 02 Apr 2024 07:43:23 +0000
Message-ID: <300703.rc1547317699@nixpkgs.nixlore.dev>
In-Reply-To: <300703.rc1547113267@nixpkgs.nixlore.dev>
References: <300703@nixpkgs.nixlore.dev> <300703.rc1547113267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300703#discussion_r1547317699
X-GitHub-Login: eopb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-information/package.nix b/pkgs/by-name/ca/cargo-information/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  ];
> +
> +  buildInputs = [
> +    openssl
> +  ] ++ lib.optionals stdenv.isDarwin [
> +    darwin.apple_sdk.frameworks.Security
> +  ];
> +

https://github.com/NixOS/nixpkgs/compare/0feae8bf3ccc1945d85f6a7d688242161ed6fd7a..fba585953a0b8211c5ae81fd6ed777ab81d2a335
