From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.python-swiftclient: 4.7.0 -> 4.8.0
Date: Mon, 26 May 2025 13:40:10 +0000
Message-ID: <410419.rc2107382567@nixpkgs.nixlore.dev>
In-Reply-To: <410419.rc2106242740@nixpkgs.nixlore.dev>
References: <410419@nixpkgs.nixlore.dev> <410419.rc2106242740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410419#discussion_r2107382567
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-swiftclient/default.nix b/pkgs/development/python-modules/python-swiftclient/default.nix
> @@ -13,15 +13,15 @@
>  
>  buildPythonPackage rec {
>    pname = "python-swiftclient";
> -  version = "4.7.0";
> +  version = "4.8.0";
>    pyproject = true;
>  
>    disabled = pythonOlder "3.6";

We don't need to track that at all, we have neither of those versions in nixpkgs.
