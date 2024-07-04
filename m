From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cosmic-tasks: 0-unstable-2024-04-30 -> 0.1.0 + rename to tasks
Date: Thu, 04 Jul 2024 14:34:51 +0000
Message-ID: <324528.rc1665796664@nixpkgs.nixlore.dev>
In-Reply-To: <324528.patch.b7aa573309f0@nixpkgs.nixlore.dev>
References: <324528@nixpkgs.nixlore.dev> <324528.patch.b7aa573309f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324528#discussion_r1665796664
X-GitHub-Login: SuperSandro2000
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

```suggestion
```
then we should just remove this to not give the impression, that darwin could easily work.
