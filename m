From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.mkdocs-awesome-nav: 2.10.1 -> 3.0.0
Date: Thu, 20 Mar 2025 11:30:59 +0000
Message-ID: <389086.rc2005398904@nixpkgs.nixlore.dev>
In-Reply-To: <389086.rc1995305513@nixpkgs.nixlore.dev>
References: <389086@nixpkgs.nixlore.dev> <389086.rc1995305513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389086#discussion_r2005398904
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mkdocs-awesome-nav/default.nix b/pkgs/development/python-modules/mkdocs-awesome-nav/default.nix
> @@ -0,0 +1,66 @@
> [...]
> +}:
> +buildPythonPackage rec {
> +  pname = "mkdocs-awesome-nav";
> +  version = "3.0.0";
> +  pyproject = true;
> +
> +  disabled = pythonOlder "3.9";
> +

Can be and i removed it here in order not to block this any longer.

But there's no policy against it and it's semantically correct. I know that python 3.9 is the oldest one in master, but it's pretty common to use nixpkgs with out-of-tree python builds and so i generally thing it does not hurt to carry that semantic info here.
