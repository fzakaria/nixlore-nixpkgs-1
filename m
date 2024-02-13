From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.pytmx: 3.31 -> 3.32
Date: Tue, 13 Feb 2024 21:59:01 +0000
Message-ID: <288668.rc1488637560@nixpkgs.nixlore.dev>
In-Reply-To: <288668.rc1488592886@nixpkgs.nixlore.dev>
References: <288668@nixpkgs.nixlore.dev> <288668.rc1488592886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288668#discussion_r1488637560
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytmx/default.nix b/pkgs/development/python-modules/pytmx/default.nix
> @@ -10,16 +10,18 @@
>  
>  buildPythonPackage rec {
>    pname = "pytmx";
> -  version = "3.31";
> +  version = "3.32";
>    format = "setuptools";

Using `setuptools-scm` instead of `setuptools` worked. Thanks.
