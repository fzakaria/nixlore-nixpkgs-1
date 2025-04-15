From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/firewalld: init
Date: Tue, 15 Apr 2025 15:15:24 +0000
Message-ID: <398587.rc2044881969@nixpkgs.nixlore.dev>
In-Reply-To: <398587.patch.cb2857835654@nixpkgs.nixlore.dev>
References: <398587@nixpkgs.nixlore.dev> <398587.patch.cb2857835654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398587#discussion_r2044881969
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/firewalld/zone.nix b/nixos/modules/services/networking/firewalld/zone.nix
> @@ -0,0 +1,261 @@
> [...]
> +          default = [ ];
> +        };
> +      };
> +    });
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    services.firewalld.zones = {

Is this list of zones copied from the default configuration? What is the intention of defining those zones?
