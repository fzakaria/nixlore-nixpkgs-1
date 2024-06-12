From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] rdio-scanner: init at 6.6.3
Date: Wed, 12 Jun 2024 07:08:06 +0000
Message-ID: <319249.rc1635927504@nixpkgs.nixlore.dev>
In-Reply-To: <319249.patch.c561517d145a@nixpkgs.nixlore.dev>
References: <319249@nixpkgs.nixlore.dev> <319249.patch.c561517d145a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319249#discussion_r1635927504
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rd/rdio-scanner/package.nix b/pkgs/by-name/rd/rdio-scanner/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +, fetchFromGitHub
> +, buildNpmPackage
> +, buildGoModule
> +}:
> +
> +let
> +  version = "6.6.3";
> +  rdio-scanner-src = fetchFromGitHub {

```suggestion
  src = fetchFromGitHub {
```
