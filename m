From: "nydragon" <nydragon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add thunderbird policies
Date: Wed, 15 May 2024 22:09:47 +0000
Message-ID: <311669.rc1602306029@nixpkgs.nixlore.dev>
In-Reply-To: <311669.patch.70b284d60cbd@nixpkgs.nixlore.dev>
References: <311669@nixpkgs.nixlore.dev> <311669.patch.70b284d60cbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311669#discussion_r1602306029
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

I reached out on [Matrix](https://matrix.to/#/!fubIsJzeAcCcjYTQvm:mozilla.org/$4byxRrFJmBIJRIm9azPT-jVF6HmSjBCNkaetM5Qip2E?via=kewis.ch&via=mozilla.org&via=matrix.org) and their [support site](https://support.mozilla.org/en-US/questions/1447457), i'll update here once I get a reply.
