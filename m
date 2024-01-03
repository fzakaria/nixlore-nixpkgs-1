From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fira-math: init at 0.3.4
Date: Wed, 03 Jan 2024 18:31:03 +0000
Message-ID: <278225.rc1440784360@nixpkgs.nixlore.dev>
In-Reply-To: <278225.r1802868906@nixpkgs.nixlore.dev>
References: <278225@nixpkgs.nixlore.dev> <278225.r1802868906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278225#discussion_r1440784360
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/fira-math/default.nix b/pkgs/data/fonts/fira-math/default.nix
> @@ -0,0 +1,30 @@
> +{ lib, fetchurl, stdenv }:
> +
> +let
> +  pname = "fira-math";
> +  version = "0.3.4";
> +in
> +stdenv.mkDerivation {

```suggestion
stdenvNoCC.mkDerivation {
```
