From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] realm-studio: init at 15.2.1
Date: Tue, 16 Jul 2024 12:23:11 +0000
Message-ID: <325967.rc1679295365@nixpkgs.nixlore.dev>
In-Reply-To: <325967.patch.416ce2c4fbd4@nixpkgs.nixlore.dev>
References: <325967@nixpkgs.nixlore.dev> <325967.patch.416ce2c4fbd4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325967#discussion_r1679295365
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/realm-studio/package.nix b/pkgs/by-name/re/realm-studio/package.nix
> @@ -0,0 +1,36 @@
> +{
> +  stdenvNoCC,
> +  lib,
> +  fetchurl,
> +  unzip,
> +}:
> +stdenvNoCC.mkDerivation (finalAttrs: {
> +

```suggestion
```
