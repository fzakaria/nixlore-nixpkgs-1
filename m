From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cosmic-tasks: 0-unstable-2024-04-30 -> 0.1.0 + rename to tasks
Date: Thu, 04 Jul 2024 14:37:08 +0000
Message-ID: <324528.rc1665799075@nixpkgs.nixlore.dev>
In-Reply-To: <324528.rc1665796664@nixpkgs.nixlore.dev>
References: <324528@nixpkgs.nixlore.dev> <324528.rc1665796664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324528#discussion_r1665799075
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tasks/package.nix b/pkgs/by-name/ta/tasks/package.nix
> @@ -0,0 +1,111 @@
> [...]
> +      darwin.apple_sdk.frameworks.CoreFoundation
> +      darwin.apple_sdk.frameworks.CoreGraphics
> +      darwin.apple_sdk.frameworks.CoreServices
> +      darwin.apple_sdk.frameworks.Foundation
> +      darwin.apple_sdk.frameworks.Metal
> +      darwin.apple_sdk.frameworks.QuartzCore
> +      darwin.apple_sdk.frameworks.Security
> +    ]

Sure, done.
