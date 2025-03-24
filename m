From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cosmic-greeter: init; nixos/cosmic: init
Date: Mon, 24 Mar 2025 20:56:44 +0000
Message-ID: <392837.rc2010914864@nixpkgs.nixlore.dev>
In-Reply-To: <392837.patch.14d55c19b584@nixpkgs.nixlore.dev>
References: <392837@nixpkgs.nixlore.dev> <392837.patch.14d55c19b584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392837#discussion_r2010914864
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktop-managers/cosmic.nix b/nixos/modules/services/desktop-managers/cosmic.nix
> @@ -0,0 +1,167 @@
> +{
> +  config,
> +  lib,
> +  pkgs,
> +  utils,
> +  ...
> +}:

 Could you add the proper attributions? I am a bit surprised they were missed, credit is important.
```suggestion
# SPDX-License-Identifier: MIT
# SPDX-FileCopyrightText: Lily Foster <lily@lily.flowers>
# Portions of this code are adapted from nixos-cosmic
# https://github.com/lilyinstarlight/nixos-cosmic

{
  config,
  lib,
  pkgs,
  utils,
  ...
}:
```
