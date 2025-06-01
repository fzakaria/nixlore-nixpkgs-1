From: "kfiz" <kfiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] homebridge: init at 1.11.0; homebridge-config-ui-x: init at 5.1.0; nixos/homebridge: init
Date: Sun, 01 Jun 2025 09:11:15 +0000
Message-ID: <262427.rc2118920151@nixpkgs.nixlore.dev>
In-Reply-To: <262427.rc2114588086@nixpkgs.nixlore.dev>
References: <262427@nixpkgs.nixlore.dev> <262427.rc2114588086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262427#discussion_r2118920151
X-GitHub-Login: kfiz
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

@JohnRTitor thanks for the additional review. @fmoda3 can you fix these?
