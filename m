From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docuseal: init at 2.1.7
Date: Thu, 16 Nov 2023 21:42:10 +0000
Message-ID: <266880.rc1396382353@nixpkgs.nixlore.dev>
In-Reply-To: <266880.rc1393365671@nixpkgs.nixlore.dev>
References: <266880@nixpkgs.nixlore.dev> <266880.rc1393365671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266880#discussion_r1396382353
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/docuseal.nix b/nixos/modules/services/web-apps/docuseal.nix
> @@ -0,0 +1,174 @@
> [...]
> +      description = lib.mdDoc ''
> +        User under which docuseal runs. If it is set to "docuseal",
> +        that user will be created, otherwise it should be set to the
> +        name of a user created elsewhere.
> +      '';
> +      type = lib.types.str;
> +      default = "docuseal";
> +    };

I am using the dynamic user for now and remove the `user` and `group` option.
