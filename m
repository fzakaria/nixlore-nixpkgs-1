From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/gotenberg: init
Date: Fri, 12 Jul 2024 02:16:21 +0000
Message-ID: <326372.rc1675017225@nixpkgs.nixlore.dev>
In-Reply-To: <326372.rc1674669537@nixpkgs.nixlore.dev>
References: <326372@nixpkgs.nixlore.dev> <326372.rc1674669537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326372#discussion_r1675017225
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gotenberg.nix b/nixos/modules/services/misc/gotenberg.nix
> @@ -0,0 +1,224 @@
> [...]
> +        default = false;
> +        description = ''
> +          Whether to enable HTTP Basic Authentication.
> +
> +          If you set this, be sure to set `GOTENBERG_API_BASIC_AUTH_USERNAME`and `GOTENBERG_API_BASIC_AUTH_PASSWORD`
> +          in your `services.gotenberg.environmentFile` file.
> +        '';
> +      };

Updated
