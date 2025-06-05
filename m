From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vector: add graceful shutdown limit option
Date: Thu, 05 Jun 2025 19:32:07 +0000
Message-ID: <414311.rc2130018552@nixpkgs.nixlore.dev>
In-Reply-To: <414311.patch.25a40ead28cb@nixpkgs.nixlore.dev>
References: <414311@nixpkgs.nixlore.dev> <414311.patch.25a40ead28cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414311#discussion_r2130018552
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/vector.nix b/nixos/modules/services/logging/vector.nix
> @@ -22,6 +22,15 @@ in
>        '';
>      };
>  
> +    gracefulShutdownLimitSecs = lib.mkOption {
> +      type = lib.types.int;

```suggestion
      type = lib.types.ints.positive;
```
