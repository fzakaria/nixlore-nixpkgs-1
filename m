From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.great-tables: fix on darwin
Date: Sat, 14 Sep 2024 17:41:19 +0000
Message-ID: <341873.rc1759781288@nixpkgs.nixlore.dev>
In-Reply-To: <341873.rc1759777972@nixpkgs.nixlore.dev>
References: <341873@nixpkgs.nixlore.dev> <341873.rc1759777972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341873#discussion_r1759781288
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/great-tables/default.nix b/pkgs/development/python-modules/great-tables/default.nix
> @@ -28,8 +33,6 @@ buildPythonPackage rec {
>    version = "0.11.0";
>    pyproject = true;
>  
> -  disabled = pythonOlder "3.9";

Other maintainers argued that keeping the `disabled` metadata when it is older than the python version we officially support was not that useful.
I also find it annoying to always check upstream information to update them. So, I have been removing them lately.
