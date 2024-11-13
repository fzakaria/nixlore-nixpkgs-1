From: "SergioRibera" <SergioRibera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simplemoji: init at 0.2.0
Date: Wed, 13 Nov 2024 14:39:11 +0000
Message-ID: <320146.rc1840445728@nixpkgs.nixlore.dev>
In-Reply-To: <320146.rc1839769662@nixpkgs.nixlore.dev>
References: <320146@nixpkgs.nixlore.dev> <320146.rc1839769662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320146#discussion_r1840445728
X-GitHub-Login: SergioRibera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/simplemoji/package.nix b/pkgs/by-name/si/simplemoji/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +    lib.optionals stdenv.hostPlatform.isDarwin [
> +      darwin.apple_sdk.frameworks.Accessibility
> +      darwin.apple_sdk.frameworks.AppKit
> +      darwin.apple_sdk.frameworks.CoreFoundation
> +      darwin.apple_sdk.frameworks.CoreGraphics
> +      darwin.apple_sdk.frameworks.Foundation
> +      darwin.apple_sdk.frameworks.OpenGL
> +    ]

Oooh, I didn't know it was no longer necessary, thank you!
