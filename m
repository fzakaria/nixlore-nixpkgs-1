From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] homebridge: init at 1.11.0; homebridge-config-ui-x: init at 5.1.0; nixos/homebridge: init
Date: Thu, 29 May 2025 19:13:38 +0000
Message-ID: <262427.rc2114588086@nixpkgs.nixlore.dev>
In-Reply-To: <262427.patch.d8fb994c9774@nixpkgs.nixlore.dev>
References: <262427@nixpkgs.nixlore.dev> <262427.patch.d8fb994c9774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262427#discussion_r2114588086
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/homebridge.nix b/nixos/modules/services/home-automation/homebridge.nix
> @@ -0,0 +1,512 @@
> [...]
> +      default = false;
> +      description = ''
> +        Allow unauthenticated requests (for easier hacking).
> +        In homebridge's own installer, this is enabled by default.
> +        Needs to be enabled if you want to control accessories:
> +        https://github.com/homebridge/homebridge-config-ui-x/wiki/Enabling-Accessory-Control
> +      '';
> +    };

use mkEnableOption, you can override the description if you wish.
