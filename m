From: "thenhnn" <thenhnn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/filesender: init
Date: Mon, 22 Apr 2024 09:18:56 +0000
Message-ID: <305132.rc1574424074@nixpkgs.nixlore.dev>
In-Reply-To: <305132.rc1573923257@nixpkgs.nixlore.dev>
References: <305132@nixpkgs.nixlore.dev> <305132.rc1573923257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305132#discussion_r1574424074
X-GitHub-Login: thenhnn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/filesender.nix b/nixos/modules/services/web-apps/filesender.nix
> @@ -0,0 +1,261 @@
> [...]
> +        default = true;
> +        description = ''
> +          Create the PostgreSQL database and database user locally.
> +        '';
> +      };
> +      hostname = mkOption {
> +        type = types.str;
> +        default = "localhost";

Fixed
