From: "litchipi" <litchipi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [23.11] mealie: init at 1.2.0
Date: Wed, 28 Feb 2024 14:15:50 +0000
Message-ID: <292081.rc1506033646@nixpkgs.nixlore.dev>
In-Reply-To: <292081.patch.29cd3214eb4a@nixpkgs.nixlore.dev>
References: <292081@nixpkgs.nixlore.dev> <292081.patch.29cd3214eb4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292081#discussion_r1506033646
X-GitHub-Login: litchipi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mealie.nix b/nixos/modules/services/web-apps/mealie.nix
> @@ -0,0 +1,79 @@
> [...]
> +      type = with lib.types; attrsOf anything;
> +      default = {};
> +      description = lib.mdDoc ''
> +        Configuration of the Mealie service.
> +
> +        See [the mealie documentation](https://nightly.mealie.io/documentation/getting-started/installation/backend-config/) for available options and default values.
> +
> +        In addition to the official documentation, you can set {env}`MEALIE_LOG_FILE`.

This last line can be removed, saw it just after the merge :skull:
