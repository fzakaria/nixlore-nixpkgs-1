From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/vpp: init module
Date: Mon, 31 Mar 2025 04:50:37 +0000
Message-ID: <347797.rc2020408665@nixpkgs.nixlore.dev>
In-Reply-To: <347797.rc2009212941@nixpkgs.nixlore.dev>
References: <347797@nixpkgs.nixlore.dev> <347797.rc2009212941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347797#discussion_r2020408665
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/vpp.nix b/nixos/modules/services/networking/vpp.nix
> @@ -0,0 +1,518 @@
> [...]
> +        };
> +      '';
> +    };
> +  };
> +
> +  config =
> +    let
> +      #TODO: systemd hardening

Will be added in another pull request later, this one is already complex enough.
