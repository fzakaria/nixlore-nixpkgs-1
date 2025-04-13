From: "soyouzpanda" <soyouzpanda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.python-ironicclient: 5.10.0 -> 5.10.1
Date: Sun, 13 Apr 2025 08:50:41 +0000
Message-ID: <397971.rc2041078258@nixpkgs.nixlore.dev>
In-Reply-To: <397971.rc2040220006@nixpkgs.nixlore.dev>
References: <397971@nixpkgs.nixlore.dev> <397971.rc2040220006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397971#discussion_r2041078258
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-ironicclient/default.nix b/pkgs/development/python-modules/python-ironicclient/default.nix
> @@ -25,12 +25,13 @@
> [...]
> -  version = "5.10.0";
> +  version = "5.10.1";
>    pyproject = true;
>  
> -  src = fetchPypi {
> -    inherit pname version;
> -    hash = "sha256-Eg2eakri5+1hPuKyq9+f4dL33il6G4LYLZvoWYfU4LY=";
> +  src = fetchgit {

Pypi does not work anymore for ironicclient, cause this [link](https://files.pythonhosted.org/packages/source/p/python-ironicclient/python-ironicclient-5.10.1.tar.gz) does not resolve.

But you're right, i'll use the Github mirror
