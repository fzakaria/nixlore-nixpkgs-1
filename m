From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.xlwt: Remove nose dependency
Date: Fri, 26 Jul 2024 22:01:56 +0000
Message-ID: <330217.rc1693640288@nixpkgs.nixlore.dev>
In-Reply-To: <330217.rc1693564705@nixpkgs.nixlore.dev>
References: <330217@nixpkgs.nixlore.dev> <330217.rc1693564705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330217#discussion_r1693640288
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/xlwt/default.nix b/pkgs/development/python-modules/xlwt/default.nix
> @@ -1,49 +1,41 @@
> [...]
> +  six,
>  }:
>  
> -buildPythonPackage rec {
> +buildPythonPackage {
>    pname = "xlwt";
> -  version = "1.3.0";
> +  version = "unstable-2018-09-16";

Wasn't aware of that, will update the version.
