From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mealie: init at 1.2.0
Date: Sat, 27 Jan 2024 22:00:50 +0000
Message-ID: <278454.rc1468664166@nixpkgs.nixlore.dev>
In-Reply-To: <278454.patch.4ebf2b54b095@nixpkgs.nixlore.dev>
References: <278454@nixpkgs.nixlore.dev> <278454.patch.4ebf2b54b095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278454#discussion_r1468664166
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mealie.nix b/nixos/modules/services/web-apps/mealie.nix
> @@ -0,0 +1,79 @@
> [...]
> +      default = "0.0.0.0";
> +      description = "Address on which the service should listen";
> +    };
> +
> +    port = lib.mkOption {
> +      type = lib.types.port;
> +      default = 9000;
> +      description = "Port on which to serve the Mealie service";

Nitpick:

```suggestion
      description = "Port on which to serve the Mealie service.";
```
