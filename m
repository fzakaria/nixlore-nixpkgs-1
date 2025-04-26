From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/top-level/stage.nix: move most nixpkgs sets to variants
Date: Sat, 26 Apr 2025 15:53:10 +0000
Message-ID: <400351.rc2061412309@nixpkgs.nixlore.dev>
In-Reply-To: <400351.patch.14386224a137@nixpkgs.nixlore.dev>
References: <400351@nixpkgs.nixlore.dev> <400351.patch.14386224a137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400351#discussion_r2061412309
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
> @@ -137,6 +137,17 @@ let
> [...]
>  
> +    allowVariants = mkOption {
> +      type = types.bool;
> +      default = true;
> +      description = ''
> +        Whether to expose the nixpkgs variants.
> +
> +        Variants are subsets of the current nixpkgs instance with different options applied.

They're not really subsets. They contain just as much as the original set.
