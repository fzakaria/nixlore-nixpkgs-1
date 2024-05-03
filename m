From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eww: 0.6.0 -> 0.6.0-unstable-2024-04-26
Date: Fri, 03 May 2024 06:41:09 +0000
Message-ID: <308718.rc1588797454@nixpkgs.nixlore.dev>
In-Reply-To: <308718.rc1588790174@nixpkgs.nixlore.dev>
References: <308718@nixpkgs.nixlore.dev> <308718.rc1588790174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308718#discussion_r1588797454
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ew/eww/package.nix b/pkgs/by-name/ew/eww/package.nix
> @@ -17,13 +19,25 @@ rustPlatform.buildRustPackage rec {
>    src = fetchFromGitHub {
>      owner = "elkowar";
>      repo = "eww";
> -    rev = "refs/tags/v${version}";
> +    rev = "v${version}";

There's absolutely no reason for this change. And it's better to be explicit especially if branches get created in the future as well as for the sake of update scripts.
