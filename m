From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reindeer: unstable-2024-03-06 -> 2024.03.11.00
Date: Wed, 13 Mar 2024 21:45:37 +0000
Message-ID: <295697.rc1523952973@nixpkgs.nixlore.dev>
In-Reply-To: <295697.patch.6da4b1f99c17@nixpkgs.nixlore.dev>
References: <295697@nixpkgs.nixlore.dev> <295697.patch.6da4b1f99c17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295697#discussion_r1523952973
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/reindeer/default.nix b/pkgs/development/tools/reindeer/default.nix
> @@ -11,16 +11,16 @@
> [...]
> -    rev = "3ec771e9608a01c90d6aac92aa77145551786c64";
> -    sha256 = "sha256-cClbSJuEs4yIjx+13GSIevZO2PWEEHVDaMEmf729keA=";
> +    rev = "1dee63766702879e1d18acef63ec085c5a9e1812";
> +    sha256 = "sha256-4Zms5N1pX8TVokrq/JwlNzYbIertJndpqTy/q8wxL44=";
>    };
>  
> -  cargoSha256 = "sha256-plkn+snWUaOH6ZxaPUbCvnNOky+eL6oY4ZHwv+qyNiE=";
> +  cargoSha256 = "sha256-4jnJj2GOzrGQl8C10gLHYeLnxuVQL+1Ps8VcuyNdrD0=";

```suggestion
  cargoHash = "sha256-4jnJj2GOzrGQl8C10gLHYeLnxuVQL+1Ps8VcuyNdrD0=";
```
