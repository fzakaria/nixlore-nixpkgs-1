From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] macos-instantview: init
Date: Tue, 15 Apr 2025 00:28:46 +0000
Message-ID: <388324.rc2043234201@nixpkgs.nixlore.dev>
In-Reply-To: <388324.patch.66231b510861@nixpkgs.nixlore.dev>
References: <388324@nixpkgs.nixlore.dev> <388324.patch.66231b510861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388324#discussion_r2043234201
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/macos-instantview/package.nix b/pkgs/by-name/ma/macos-instantview/package.nix
> @@ -0,0 +1,44 @@
> +{
> +  stdenvNoCC,
> +  fetchurl,
> +  lib,
> +  _7zz,
> +}:
> +
> +stdenvNoCC.mkDerivation (self: {

nit: best to follow convention here
```suggestion
stdenvNoCC.mkDerivation (finalAttrs: {
```
