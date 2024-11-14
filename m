From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reth: init at 1.3.12
Date: Thu, 14 Nov 2024 16:48:53 +0000
Message-ID: <284172.rc1842576360@nixpkgs.nixlore.dev>
In-Reply-To: <284172.patch.477c19b38b0f@nixpkgs.nixlore.dev>
References: <284172@nixpkgs.nixlore.dev> <284172.patch.477c19b38b0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284172#discussion_r1842576360
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/reth/package.nix b/pkgs/by-name/re/reth/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    rustPlatform.bindgenHook
> +  ];
> +
> +  buildInputs = lib.optionals stdenv.isDarwin [
> +    darwin.apple_sdk.frameworks.Security
> +  ];

I think this is no longer needed.
