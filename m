From: "ShaddyDC" <ShaddyDC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Blender darwin
Date: Tue, 07 May 2024 06:57:03 +0000
Message-ID: <307833.rc1591906087@nixpkgs.nixlore.dev>
In-Reply-To: <307833.patch.442860880f7f@nixpkgs.nixlore.dev>
References: <307833@nixpkgs.nixlore.dev> <307833.patch.442860880f7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307833#discussion_r1591906087
X-GitHub-Login: ShaddyDC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/blender/default.nix b/pkgs/applications/misc/blender/default.nix
> @@ -248,18 +250,22 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>            openal
> -          openvdb # OpenVDB currently doesn't build on darwin
>            openxr-loader
> +          pyPkgsOpenusd
>          ]
>        else
>          [
> +          embree

Same here about alphabetical position. Looks like upper case letters and then lower case
