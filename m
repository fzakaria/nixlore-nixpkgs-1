From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bat-extras: 2023.06.15 -> 2024.02.12
Date: Fri, 16 Feb 2024 13:07:24 +0000
Message-ID: <288611.rc1492431667@nixpkgs.nixlore.dev>
In-Reply-To: <288611.patch.92d048aec6be@nixpkgs.nixlore.dev>
References: <288611@nixpkgs.nixlore.dev> <288611.patch.92d048aec6be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288611#discussion_r1492431667
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/bat-extras/default.nix b/pkgs/tools/misc/bat-extras/default.nix
> @@ -28,13 +28,13 @@ let
> [...]
>    core = stdenv.mkDerivation rec {
>      pname   = "bat-extras";
> -    version = "2023.06.15";
> +    version = "2024.02.12";
>  
>      src = fetchFromGitHub {
>        owner  = "eth-p";
>        repo   = pname;

Please don't use this.

`repo = pname;` is nice for DRY but creates a binding that goes too far.

See further information about this here: https://github.com/nix-community/nixpkgs-lint/issues/21
