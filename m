From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] python3Packages: unbreak packages that no longer seem to be broken (mostly on Darwin)
Date: Fri, 28 Jun 2024 17:22:08 +0000
Message-ID: <317828.rc1659081354@nixpkgs.nixlore.dev>
In-Reply-To: <317828.patch.27c7d52f1df4@nixpkgs.nixlore.dev>
References: <317828@nixpkgs.nixlore.dev> <317828.patch.27c7d52f1df4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317828#discussion_r1659081354
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mouseinfo/default.nix b/pkgs/development/python-modules/mouseinfo/default.nix
> @@ -13,7 +12,7 @@ buildPythonPackage rec {
>  
>    src = fetchFromGitHub {
>      owner = "asweigart";
> -    repo = "mouseinfo";
> +    repo = pname;

Same
