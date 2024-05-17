From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] picom-pijulius: init at 8.2-unstable-2024-04-30
Date: Fri, 17 May 2024 06:12:56 +0000
Message-ID: <312338.rc1604398584@nixpkgs.nixlore.dev>
In-Reply-To: <312338.patch.b537d168222d@nixpkgs.nixlore.dev>
References: <312338@nixpkgs.nixlore.dev> <312338.patch.b537d168222d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312338#discussion_r1604398584
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/picom-pijulius/package.nix b/pkgs/by-name/pi/picom-pijulius/package.nix
> @@ -0,0 +1,19 @@
> +{ picom, lib, fetchFromGitHub }:
> +picom.overrideAttrs (oldAttrs: rec {
> +  pname = "picom-pijulius";
> +  version = "e7b1488";

The git commit should not be the version please follow the version sheme for unstable versions from https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#conventions
