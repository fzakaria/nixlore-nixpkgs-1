From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix kmscon module
Date: Sat, 03 Jan 2026 03:23:58 +0000
Message-ID: <391574.rc2658682624@nixpkgs.nixlore.dev>
In-Reply-To: <391574@nixpkgs.nixlore.dev>
References: <391574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391574#discussion_r2658682624
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libtsm/package.nix b/pkgs/by-name/li/libtsm/package.nix
> @@ -4,32 +4,40 @@
> [...]
>  }:
> -
> -stdenv.mkDerivation {
> +stdenv.mkDerivation (finalAttrs: {
>    pname = "libtsm";
> -  version = "4.0.2-unstable-2023-12-24";
> +  version = "4.3.0-unstable-2025-12-23";
> +  # version = "4.3.0";

```suggestion
```
