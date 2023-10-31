From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-icons: init at unstable-2023-08-30
Date: Tue, 31 Oct 2023 14:59:39 +0000
Message-ID: <264225.rc1377731111@nixpkgs.nixlore.dev>
In-Reply-To: <264225.patch.d26fb8f0ba5f@nixpkgs.nixlore.dev>
References: <264225@nixpkgs.nixlore.dev> <264225.patch.d26fb8f0ba5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264225#discussion_r1377731111
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-icons/package.nix b/pkgs/by-name/co/cosmic-icons/package.nix
> @@ -0,0 +1,46 @@
> +{
> +  lib,
> +  stdenvNoCC,
> +  fetchFromGitHub,
> +  just,
> +  pop-icon-theme,
> +  hicolor-icon-theme,
> +}:

This does not follow the syntax conventions documented in CONTRIBUTING.md:

> - Function formal arguments are written as:
> 
>   ```nix
>   { arg1, arg2, arg3 }:
>   ```
> 
>   but if they don't fit on one line they're written as:
> 
>   ```nix
>   { arg1, arg2, arg3
>   , arg4, ...
>   , # Some comment...
>     argN
>   }:
>   ```
