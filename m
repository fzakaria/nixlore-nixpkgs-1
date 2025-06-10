From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.kcas: 0.6.1 -> 0.7.0
Date: Tue, 10 Jun 2025 08:35:46 +0000
Message-ID: <415137.rc2137272025@nixpkgs.nixlore.dev>
In-Reply-To: <415137.patch.1b6b03c650bd@nixpkgs.nixlore.dev>
References: <415137@nixpkgs.nixlore.dev> <415137.patch.1b6b03c650bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415137#discussion_r2137272025
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/kcas/default.nix b/pkgs/development/ocaml-modules/kcas/default.nix
> @@ -5,28 +5,44 @@
> [...]
>  
>    propagatedBuildInputs = [
>      domain-local-await
>      domain-local-timeout
> +    multicore-magic
> +    backoff
> +    domain_shims
> +    mdx

`mdx` belongs to `checkInputs` and not to `propagatedBuildInputs`.
