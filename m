From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] suspicious-package: init at 4.6
Date: Fri, 21 Feb 2025 00:55:40 +0000
Message-ID: <371292.rc1964584546@nixpkgs.nixlore.dev>
In-Reply-To: <371292.patch.b7570aed1988@nixpkgs.nixlore.dev>
References: <371292@nixpkgs.nixlore.dev> <371292.patch.b7570aed1988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371292#discussion_r1964584546
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/suspicious-package/package.nix b/pkgs/by-name/su/suspicious-package/package.nix
> @@ -0,0 +1,45 @@
> +{
> +  lib,
> +  fetchurl,
> +  stdenv,

```suggestion
  lib,
  stdenv,
  fetchurl,
```
