From: "qvalentin" <qvalentin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] spliit: init at 1.19.1
Date: Sun, 07 Dec 2025 19:14:13 +0000
Message-ID: <394621.rc2596532238@nixpkgs.nixlore.dev>
In-Reply-To: <394621.rc2596477479@nixpkgs.nixlore.dev>
References: <394621@nixpkgs.nixlore.dev> <394621.rc2596477479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394621#discussion_r2596532238
X-GitHub-Login: qvalentin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/spliit.nix b/nixos/modules/services/web-apps/spliit.nix
> @@ -0,0 +1,245 @@
> [...]
> +        type = types.nullOr types.path;
> +        default = null;
> +        example = "/run/keys/spliit-dbpassword";
> +        description = ''
> +          A file containing the password corresponding to
> +          [](#opt-services.spliit.database.user).
> +        '';
> +      };

I think database.user and database.name should still be configurable?
