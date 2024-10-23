From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Update OpenStack packages
Date: Wed, 23 Oct 2024 19:38:03 +0000
Message-ID: <350764.rc1813429172@nixpkgs.nixlore.dev>
In-Reply-To: <350764.patch.55131d78ae2b@nixpkgs.nixlore.dev>
References: <350764@nixpkgs.nixlore.dev> <350764.patch.55131d78ae2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350764#discussion_r1813429172
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openstackdocstheme/default.nix b/pkgs/development/python-modules/openstackdocstheme/default.nix
> @@ -11,21 +11,19 @@
> [...]
>  buildPythonPackage rec {
>    pname = "openstackdocstheme";
> -  version = "3.3.0";
> +  version = "3.4.0";
>    pyproject = true;
>  
>    # breaks on import due to distutils import through pbr.packaging
>    disabled = pythonAtLeast "3.12";

Note for reviewers: I will remove this disabled check in another PR for Python 3.12 support, because it requires to add distutils dependency to pbr (needs to go to staging branch).
