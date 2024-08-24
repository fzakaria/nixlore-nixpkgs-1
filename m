From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/39] treewide: modernize python packages
Date: Sat, 24 Aug 2024 13:58:41 +0000
Message-ID: <336899.rc1729995675@nixpkgs.nixlore.dev>
In-Reply-To: <336899.patch.1373e907d535@nixpkgs.nixlore.dev>
References: <336899@nixpkgs.nixlore.dev> <336899.patch.1373e907d535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336899#discussion_r1729995675
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scrapy-fake-useragent/default.nix b/pkgs/development/python-modules/scrapy-fake-useragent/default.nix
> @@ -1,9 +1,11 @@
>  {
>    lib,
>    buildPythonPackage,
> +  setuptools,
>    fake-useragent,
>    faker,
>    fetchFromGitHub,
> +  pytest-cov-stub,

Nice
