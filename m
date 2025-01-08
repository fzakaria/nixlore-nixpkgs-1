From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Modular services
Date: Wed, 08 Jan 2025 20:19:24 +0000
Message-ID: <372170.rc1907813273@nixpkgs.nixlore.dev>
In-Reply-To: <372170.patch.b51a6c3531c6@nixpkgs.nixlore.dev>
References: <372170@nixpkgs.nixlore.dev> <372170.patch.b51a6c3531c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372170#discussion_r1907813273
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/service/systemd/service.nix b/nixos/modules/system/service/systemd/service.nix
> @@ -0,0 +1,69 @@
> [...]
> +          ];
> +        }
> +      );
> +    };
> +  };
> +  config = {
> +    # Note that this is the systemd.services option above, not the system one.
> +    systemd.services."" = {

What's the point of this empty service?
