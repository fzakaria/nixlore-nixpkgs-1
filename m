From: "nydragon" <nydragon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add thunderbird policies
Date: Thu, 16 May 2024 01:03:54 +0000
Message-ID: <311669.rc1602416307@nixpkgs.nixlore.dev>
In-Reply-To: <311669.patch.70b284d60cbd@nixpkgs.nixlore.dev>
References: <311669@nixpkgs.nixlore.dev> <311669.patch.70b284d60cbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311669#discussion_r1602416307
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

Didn't really amount to much, you can look at the Matrix conversation for details.

So we could either point to the repo root, which links to the different ESR versions of the doc or write a small script that selects the previous ESR version based on the packaged Thunderbird version and builds the link.

I think linking to the repo root might be more reliable
