From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cosmic-ext-tweaks: init at 0.1.3
Date: Tue, 04 Feb 2025 22:49:39 +0000
Message-ID: <379419.rc1942002532@nixpkgs.nixlore.dev>
In-Reply-To: <379419.patch.e86d97f2be50@nixpkgs.nixlore.dev>
References: <379419@nixpkgs.nixlore.dev> <379419.patch.e86d97f2be50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379419#discussion_r1942002532
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cosmic-ext-tweaks/package.nix b/pkgs/by-name/co/cosmic-ext-tweaks/package.nix
> @@ -0,0 +1,80 @@
> +{
> +  lib,
> +  rustPlatform,
> +  stdenv,

```suggestion
  lib,
  stdenv,
  rustPlatform,
```
nit: `lib` and `stdenv` should always be at the top.
