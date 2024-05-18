From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] picom-pijulius: init at 8.2-unstable-2024-04-30
Date: Sat, 18 May 2024 01:14:04 +0000
Message-ID: <312338.rc1605637357@nixpkgs.nixlore.dev>
In-Reply-To: <312338.rc1605620848@nixpkgs.nixlore.dev>
References: <312338@nixpkgs.nixlore.dev> <312338.rc1605620848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312338#discussion_r1605637357
X-GitHub-Login: Gerg-L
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

No you can't...
You can change it to _: though
