From: "litchipi" <litchipi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mealie: init at 1.2.0
Date: Thu, 04 Jan 2024 07:54:37 +0000
Message-ID: <278454.rc1441436359@nixpkgs.nixlore.dev>
In-Reply-To: <278454.rc1440430075@nixpkgs.nixlore.dev>
References: <278454@nixpkgs.nixlore.dev> <278454.rc1440430075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278454#discussion_r1441436359
X-GitHub-Login: litchipi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mealie.nix b/nixos/modules/services/web-apps/mealie.nix
> @@ -0,0 +1,108 @@
> [...]
> +    enable = lib.mkEnableOption "Mealie, a recipe manager and meal planner";
> +
> +    # TODO allow_signup
> +
> +    host = lib.mkOption {
> +      type = lib.types.str;
> +      default = "localhost";
> +      description = "Host on which creating the URL on the service";

Only links for the UI

EDIT: Changed the option name to `url_host` for clarity purpose
