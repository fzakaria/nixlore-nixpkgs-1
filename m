From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] immich-public-proxy: init at 1.5.4, nixos/immich-public-proxy: init module
Date: Mon, 09 Dec 2024 00:23:23 +0000
Message-ID: <362907.rc1875119169@nixpkgs.nixlore.dev>
In-Reply-To: <362907.patch.62780717634c@nixpkgs.nixlore.dev>
References: <362907@nixpkgs.nixlore.dev> <362907.patch.62780717634c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362907#discussion_r1875119169
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/immich-public-proxy.nix b/nixos/modules/services/web-apps/immich-public-proxy.nix
> @@ -0,0 +1,108 @@
> [...]
> +      default = "ipp";
> +      description = "The user IPP should run as.";
> +    };
> +    group = mkOption {
> +      type = types.str;
> +      default = "ipp";
> +      description = "The group IPP should run as.";
> +    };

```suggestion
```
Use `DynamicUser` instead.
