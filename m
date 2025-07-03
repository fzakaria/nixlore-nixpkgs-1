From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/backrest: init
Date: Thu, 03 Jul 2025 13:56:25 +0000
Message-ID: <422093.rc2182866350@nixpkgs.nixlore.dev>
In-Reply-To: <422093.patch.b6c31d7045fd@nixpkgs.nixlore.dev>
References: <422093@nixpkgs.nixlore.dev> <422093.patch.b6c31d7045fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422093#discussion_r2182866350
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/backrest.nix b/nixos/modules/services/backup/backrest.nix
> @@ -0,0 +1,183 @@
> [...]
> +      default = "${rootDir}/cache";
> +    };
> +  };
> +
> +  config =
> +    let
> +      cfg = config.services.backrest;
> +    in

```suggestion
```
This better belong at the top
