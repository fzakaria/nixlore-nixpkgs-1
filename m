From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gossip: add missing dependencies
Date: Wed, 11 Sep 2024 12:42:55 +0000
Message-ID: <341182.rc1754384595@nixpkgs.nixlore.dev>
In-Reply-To: <341182.patch.fa7001de6db2@nixpkgs.nixlore.dev>
References: <341182@nixpkgs.nixlore.dev> <341182.patch.fa7001de6db2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341182#discussion_r1754384595
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gossip/package.nix b/pkgs/by-name/go/gossip/package.nix
> @@ -47,32 +49,43 @@ rustPlatform.buildRustPackage rec {
> [...]
> +      libxkbcommon
> +      openssl
> +    ]
> +    ++ lib.optionals stdenv.isDarwin [
> +      darwin.apple_sdk.frameworks.AppKit
> +      darwin.apple_sdk.frameworks.Cocoa
> +      darwin.apple_sdk.frameworks.CoreGraphics
> +      darwin.apple_sdk.frameworks.Foundation

```suggestion
      darwin.apple_sdk.frameworks.Foundation
      darwin.apple_sdk.frameworks.ForceFeedback
```
