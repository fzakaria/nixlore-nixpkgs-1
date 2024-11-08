From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diebahn: 2.7.0 -> 2.7.1
Date: Fri, 08 Nov 2024 15:13:05 +0000
Message-ID: <354269.rc1834560722@nixpkgs.nixlore.dev>
In-Reply-To: <354269.patch.af0f979e328d@nixpkgs.nixlore.dev>
References: <354269@nixpkgs.nixlore.dev> <354269.patch.af0f979e328d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354269#discussion_r1834560722
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/diebahn/default.nix b/pkgs/applications/misc/diebahn/default.nix
> @@ -45,6 +46,7 @@ stdenv.mkDerivation rec {
>      rustPlatform.cargoSetupHook
>      rustc
>      wrapGAppsHook4
> +    blueprint-compiler

It would be nice to keep the alphabetical order.
