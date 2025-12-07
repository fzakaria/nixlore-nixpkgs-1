From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] spliit: init at 1.19.1
Date: Sun, 07 Dec 2025 17:52:01 +0000
Message-ID: <394621.rc2596477479@nixpkgs.nixlore.dev>
In-Reply-To: <394621.patch.a97b339de864@nixpkgs.nixlore.dev>
References: <394621@nixpkgs.nixlore.dev> <394621.patch.a97b339de864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394621#discussion_r2596477479
X-GitHub-Login: dotlambda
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

Let's make people configure the database themselves if they don't use a local one.
```suggestion
```
