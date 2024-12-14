From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.nox: apply backport for wntrblm/nox#903
Date: Sat, 14 Dec 2024 21:48:24 +0000
Message-ID: <365251.rc1885399629@nixpkgs.nixlore.dev>
In-Reply-To: <365251.patch.1d423154ab19@nixpkgs.nixlore.dev>
References: <365251@nixpkgs.nixlore.dev> <365251.patch.1d423154ab19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365251#discussion_r1885399629
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nox/default.nix b/pkgs/development/python-modules/nox/default.nix
> @@ -29,6 +30,11 @@ buildPythonPackage rec {
>      hash = "sha256-GdNz34A8IKwPG/270sY5t3SoggGCZMWfDq/Wyhk0ez8=";
>    };
>  
> +  patches = [

using fetchpatch is preferred
