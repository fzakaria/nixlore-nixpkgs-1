From: "lorenzleutgeb" <lorenzleutgeb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/radicle: init services
Date: Wed, 29 May 2024 09:43:33 +0000
Message-ID: <314440.rc1618580573@nixpkgs.nixlore.dev>
In-Reply-To: <314440.patch.88fb6d37e393@nixpkgs.nixlore.dev>
References: <314440@nixpkgs.nixlore.dev> <314440.patch.88fb6d37e393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314440#discussion_r1618580573
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/radicle.nix b/nixos/modules/services/misc/radicle.nix
> @@ -0,0 +1,523 @@
> [...]
> +          default = [ ];
> +          description = "Extra arguments for `radicle-httpd`";
> +        };
> +      };
> +      node = {
> +        listenAddress = mkOption {
> +          type = types.str;
> +          default = "0.0.0.0";

```suggestion
          default = "0.0.0.0";
          example = "127.0.0.1";
```
