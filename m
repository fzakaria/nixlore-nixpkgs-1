From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/alist: init module
Date: Mon, 10 Jun 2024 08:34:21 +0000
Message-ID: <309156.rc1632832930@nixpkgs.nixlore.dev>
In-Reply-To: <309156.rc1632799811@nixpkgs.nixlore.dev>
References: <309156@nixpkgs.nixlore.dev> <309156.rc1632799811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309156#discussion_r1632832930
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/alist.nix b/nixos/modules/services/web-apps/alist.nix
> @@ -0,0 +1,295 @@
> [...]
> +                type = lib.types.str;
> +                default = "";
> +                description = ''
> +                  Unix socket file permission, set to the appropriate permissions
> +                '';
> +              };
> +            };
> +            temp_dir = lib.mkOption {

We should specific this part because `services.alist.settings` is actually used to generate config file.
