From: "StayBlue" <StayBlue@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] argon: init at 2.0.21
Date: Wed, 04 Dec 2024 10:42:51 +0000
Message-ID: <351091.rc1869192737@nixpkgs.nixlore.dev>
In-Reply-To: <351091.rc1865691991@nixpkgs.nixlore.dev>
References: <351091@nixpkgs.nixlore.dev> <351091.rc1865691991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351091#discussion_r1869192737
X-GitHub-Login: StayBlue
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/argon/package.nix b/pkgs/by-name/ar/argon/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +      zstd
> +    ]
> +    ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +      darwin.apple_sdk.frameworks.CoreFoundation
> +      darwin.apple_sdk.frameworks.CoreServices
> +      darwin.apple_sdk.frameworks.Foundation
> +      darwin.apple_sdk.frameworks.Security
> +      darwin.apple_sdk.frameworks.SystemConfiguration

The package didn't build on my M2 system without at least having Foundation and SystemConfiguration.
