From: "nydragon" <nydragon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add thunderbird policies
Date: Wed, 15 May 2024 13:51:40 +0000
Message-ID: <311669.rc1601695988@nixpkgs.nixlore.dev>
In-Reply-To: <311669.patch.70b284d60cbd@nixpkgs.nixlore.dev>
References: <311669@nixpkgs.nixlore.dev> <311669.patch.70b284d60cbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311669#discussion_r1601695988
X-GitHub-Login: nydragon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/thunderbird.nix b/nixos/modules/programs/thunderbird.nix
> @@ -0,0 +1,97 @@
> [...]
> +  config,
> +  lib,
> +  ...
> +}:
> +let
> +  cfg = config.programs.thunderbird;
> +  policyFormat = pkgs.formats.json { };
> +  thunderbirdVersion = "115";

They do not have issues activated in their repository and I doubt they would make changes to accommodate us.

The Firefox package links to the most up to date version of the documentation regardless of Firefox version, so I suppose we could just link to the [github repository root](https://github.com/thunderbird/policy-templates) where a user can select their version or to [enterprise.thunderbird.net/manage-updates-policies-and-customization](https://enterprise.thunderbird.net/manage-updates-policies-and-customization/managing-thunderbird-policies/customizing-thunderbird-using-policies.json), which in turn links to GitHub.

I'll write them a support ticket making this request, but this will take some time to happen, if at all.
