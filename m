From: "noiioiu" <noiioiu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.plink: init at 2.4.6
Date: Tue, 27 May 2025 12:00:37 +0000
Message-ID: <411057.rc2108999458@nixpkgs.nixlore.dev>
In-Reply-To: <411057.rc2108982138@nixpkgs.nixlore.dev>
References: <411057@nixpkgs.nixlore.dev> <411057.rc2108982138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411057#discussion_r2108999458
X-GitHub-Login: noiioiu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/plink/default.nix b/pkgs/development/python-modules/plink/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  dependencies = [ tkinter ];
> +
> +  pythonImportsCheck = [ "plink" ];
> +
> +  meta = {
> +    description = "Full featured Tk-based knot and link editor";
> +    homepage = "https://3-manifolds.github.io/PLink";
> +    license = lib.licenses.gpl2Plus;

The readme on github says:

> All parts of this package are released under the [GNU General Public License, version 2](http://www.gnu.org/licenses/gpl-2.0.txt) **or (at your discretion) any later version** as published by the Free Software Foundation.

And [pypi](https://pypi.org/project/plink/) lists the license as:
> [OSI Approved :: GNU General Public License v2 or later (GPLv2+)](https://pypi.org/search/?c=License+%3A%3A+OSI+Approved+%3A%3A+GNU+General+Public+License+v2+or+later+%28GPLv2%2B%29)
