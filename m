From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cosmic: allow users to exclude packages
Date: Tue, 29 Apr 2025 06:43:43 +0000
Message-ID: <401159.rc2065606505@nixpkgs.nixlore.dev>
In-Reply-To: <401159.rc2065591635@nixpkgs.nixlore.dev>
References: <401159@nixpkgs.nixlore.dev> <401159.rc2065591635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401159#discussion_r2065606505
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktop-managers/cosmic.nix b/nixos/modules/services/desktop-managers/cosmic.nix
> @@ -150,5 +151,20 @@ in
> [...]
> +        packages from the environment which also includes some packages that the
> +        maintainers of the COSMIC DE deem necessary for the COSMIC DE to start
> +        and initialize. Excluding said packages creates a high probability that
> +        the COSMIC DE will fail to initialize properly, or completely. This is an
> +        unsupported use case. If this was not intentional, please assign an empty
> +        list to the `environment.cosmic.excludePackages` option. If you want to
> +        exclude non-essential packages, please look at the NixOS module for the
> +        COSMIC DE and look for the essential packages in the `corePkgs` list.

I'd have a look for other warning disabling options in NixOS and try to follow any pattern that emerges — I don't work with NixOS modules a lot so I don't know.
