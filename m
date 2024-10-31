From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Transmission: add `darwin` .dmg and .app
Date: Thu, 31 Oct 2024 10:14:32 +0000
Message-ID: <352502.rc1824208865@nixpkgs.nixlore.dev>
In-Reply-To: <352502.r2407552107@nixpkgs.nixlore.dev>
References: <352502@nixpkgs.nixlore.dev> <352502.r2407552107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352502#discussion_r1824208865
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/transmission_4-macos-bin/package.nix b/pkgs/by-name/tr/transmission_4-macos-bin/package.nix
> @@ -0,0 +1,54 @@
> +{
> +  stdenv,
> +  lib,
> +  fetchurl,
> +  _7zz,
> +}:
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "transmission";

would it be helpful if this package was named differently to avoid possible name collisions?
```suggestion
  pname = "transmission_4-bin";
```
