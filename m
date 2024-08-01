From: "MinerSebas" <MinerSebas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] firefly-iii-data-importer: create nixos module for the data importer
Date: Thu, 01 Aug 2024 13:59:34 +0000
Message-ID: <331524.rc1700255585@nixpkgs.nixlore.dev>
In-Reply-To: <331524.patch.bbba240fbe00@nixpkgs.nixlore.dev>
References: <331524@nixpkgs.nixlore.dev> <331524.patch.bbba240fbe00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331524#discussion_r1700255585
X-GitHub-Login: MinerSebas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/firefly-iii-data-importer.nix b/nixos/modules/services/web-apps/firefly-iii-data-importer.nix
> @@ -0,0 +1,58 @@
> [...]
> +      default = "0.0.0.0";
> +      description = "Address on which the service should listen.";
> +    };
> +
> +    port = lib.mkOption {
> +      type = lib.types.port;
> +      default = 9000;
> +      description = "Port on which to serve the Mealie service.";

```suggestion
      description = "Port on which to serve the Firefly-iii Data importer service.";
```
