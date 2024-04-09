From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gancio: init at 1.19.0
Date: Tue, 09 Apr 2024 12:42:53 +0000
Message-ID: <279011.rc1557569419@nixpkgs.nixlore.dev>
In-Reply-To: <279011.patch.f5e44554c4ef@nixpkgs.nixlore.dev>
References: <279011@nixpkgs.nixlore.dev> <279011.patch.f5e44554c4ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279011#discussion_r1557569419
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/gancio.nix b/nixos/modules/services/web-apps/gancio.nix
> @@ -0,0 +1,273 @@
> [...]
> +      description = lib.mdDoc "The user (and database name) used to run the gancio server";
> +      default = "gancio";
> +    };
> +
> +    hostName = lib.mkOption {
> +      type = lib.types.str;
> +      default = "localhost";
> +      description = lib.mdDoc "Web hostname to serve gancio on (nginx)";

```suggestion
      description = lib.mdDoc "The domain under which gancio will be reachable via nginx";
```
