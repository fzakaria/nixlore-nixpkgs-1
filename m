From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] picom-pijulius: init at 8.2-unstable-2024-04-30
Date: Sat, 18 May 2024 00:02:57 +0000
Message-ID: <312338.rc1605620848@nixpkgs.nixlore.dev>
In-Reply-To: <312338.patch.b537d168222d@nixpkgs.nixlore.dev>
References: <312338@nixpkgs.nixlore.dev> <312338.patch.b537d168222d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312338#discussion_r1605620848
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/picom-pijulius/package.nix b/pkgs/by-name/pi/picom-pijulius/package.nix
> @@ -0,0 +1,27 @@
> +{
> +  picom,
> +  lib,
> +  fetchFromGitHub,
> +  pcre
> +}:
> +picom.overrideAttrs (
> +  finalAttrs: previousAttrs: {

we can drop `finalAttrs` since it's not used here.

```suggestion
  previousAttrs: {
```
