From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: write improved documentation for nixosOptionsDoc
Date: Thu, 14 Mar 2024 16:25:36 +0000
Message-ID: <295279.rc1525168491@nixpkgs.nixlore.dev>
In-Reply-To: <295279.patch.add1d2b6e045@nixpkgs.nixlore.dev>
References: <295279@nixpkgs.nixlore.dev> <295279.patch.add1d2b6e045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295279#discussion_r1525168491
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-options-doc/default.nix b/nixos/lib/make-options-doc/default.nix
> @@ -1,20 +1,109 @@
> [...]
> +      inherit (eval) options;
>      }
> +  ```
> +
> +  ## Example: Nix modules
> 
> +  Nix modules don't always represent a NixOS configuration.
> +  In that case you can use `lib.evalModules` to evaluate the modules.

```suggestion
  `lib.evalModules` can also be used to evaluate non-NixOS modules.
```
