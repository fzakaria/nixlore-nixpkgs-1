From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-24.11] cargo-lambda: move to pkgs/by-name, small refactorings
Date: Fri, 07 Feb 2025 18:01:04 +0000
Message-ID: <380155.rc1946950470@nixpkgs.nixlore.dev>
In-Reply-To: <380155.rc1946947990@nixpkgs.nixlore.dev>
References: <380155@nixpkgs.nixlore.dev> <380155.rc1946947990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380155#discussion_r1946950470
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-lambda/package.nix b/pkgs/by-name/ca/cargo-lambda/package.nix
> @@ -19,10 +17,10 @@ rustPlatform.buildRustPackage rec {
>    version = "1.5.0";
>  
>    src = fetchFromGitHub {
> -    owner = pname;
> -    repo = pname;
> -    rev = "v${version}";
> -    hash = "sha256-58kVtwBZEAlv9eVesqmWMZ+KxAwEiGMm8mCf9X5tPMI=";

Verified manually, the previous hash was correct, will restore and double check the hash on master
