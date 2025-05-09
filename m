From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosMinimal: init - nixos with minimal modules
Date: Fri, 09 May 2025 13:34:40 +0000
Message-ID: <401751.rc2081708442@nixpkgs.nixlore.dev>
In-Reply-To: <401751.r2828375144@nixpkgs.nixlore.dev>
References: <401751@nixpkgs.nixlore.dev> <401751.r2828375144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401751#discussion_r2081708442
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18664,6 +18664,30 @@ with pkgs;
> [...]
> +
> +        # The system is inherited from the current pkgs above.
> +        # Set it to null, to remove the "legacy" entrypoint's non-hermetic default.
> +        system = null;
> +      };
> +    in
> +    lib.warn "nixosMinimal is experimental and subject to change" c.config.system.build // c;
> +

Use the existing minimal entrypoint instead.

```suggestion
```
