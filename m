From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitwarden-desktop: 2025.1.1 -> 2025.2.0
Date: Wed, 19 Feb 2025 20:29:49 +0000
Message-ID: <381008.rc1962331672@nixpkgs.nixlore.dev>
In-Reply-To: <381008.patch.1d30d4c92426@nixpkgs.nixlore.dev>
References: <381008@nixpkgs.nixlore.dev> <381008.patch.1d30d4c92426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381008#discussion_r1962331672
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitwarden-desktop/package.nix b/pkgs/by-name/bi/bitwarden-desktop/package.nix
> @@ -3,7 +3,9 @@
>    buildNpmPackage,
>    cargo,
>    copyDesktopItems,
> -  electron_33,
> +  electron_34,
> +  esbuild,
> +  buildGoModule,

```suggestion
```
