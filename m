From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] fish: 3.7.1 -> 4.0
Date: Wed, 25 Dec 2024 21:22:02 +0000
Message-ID: <367229.rc1897479697@nixpkgs.nixlore.dev>
In-Reply-To: <367229.rc1896535375@nixpkgs.nixlore.dev>
References: <367229@nixpkgs.nixlore.dev> <367229.rc1896535375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367229#discussion_r1897479697
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/default.nix b/pkgs/shells/fish/default.nix
> @@ -141,9 +148,9 @@ let
> [...]
>  
> -  fish = stdenv.mkDerivation rec {
> +  fish = stdenv.mkDerivation (finalAttrs: {
>      pname = "fish";
> -    version = "3.7.1";
> +    version = "4.0b1";
>  
>      src = fetchurl {

> Install sphinx before you run cmake.

Also known as just putting `sphinx` in `nativeBuildInputs` and hoping `cmake` picks it up.

(ideally put the `fetchFromGithub` and `sphinx` improvements in separate commits)
