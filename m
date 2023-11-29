From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] screenly-cli: init at 0.2.3
Date: Wed, 29 Nov 2023 17:03:41 +0000
Message-ID: <270678.rc1409611309@nixpkgs.nixlore.dev>
In-Reply-To: <270678.patch.9c4dd01dea63@nixpkgs.nixlore.dev>
References: <270678@nixpkgs.nixlore.dev> <270678.patch.9c4dd01dea63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270678#discussion_r1409611309
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/screenly-cli/package.nix b/pkgs/by-name/sc/screenly-cli/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +    darwin.apple_sdk.frameworks.CoreFoundation
> +    darwin.apple_sdk.frameworks.CoreServices
> +    darwin.apple_sdk.frameworks.Security
> +    darwin.apple_sdk.frameworks.SystemConfiguration
> +  ];
> +
> +  meta = {
> +    description = "Screenly provides tools for managing digital signs and screens at scale.";

```suggestion
    description = "Tools for managing digital signs and screens at scale";
```
