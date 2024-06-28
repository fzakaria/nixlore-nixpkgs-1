From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/32] python3Packages: unbreak packages that no longer seem to be broken (mostly on Darwin)
Date: Fri, 28 Jun 2024 17:21:52 +0000
Message-ID: <317828.rc1659081122@nixpkgs.nixlore.dev>
In-Reply-To: <317828.patch.fb7858ba5d5d@nixpkgs.nixlore.dev>
References: <317828@nixpkgs.nixlore.dev> <317828.patch.fb7858ba5d5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317828#discussion_r1659081122
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pylibjpeg/default.nix b/pkgs/development/python-modules/pylibjpeg/default.nix
> @@ -40,7 +39,7 @@ buildPythonPackage rec {
>  
>    src = fetchFromGitHub {
>      owner = "pydicom";
> -    repo = "pylibjpeg";
> +    repo = pname;

Same.
