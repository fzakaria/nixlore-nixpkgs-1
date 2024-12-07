From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.plyara: init at 2.1.1
Date: Sat, 07 Dec 2024 22:00:03 +0000
Message-ID: <362909.rc1874570533@nixpkgs.nixlore.dev>
In-Reply-To: <362909.patch.205a24071cff@nixpkgs.nixlore.dev>
References: <362909@nixpkgs.nixlore.dev> <362909.patch.205a24071cff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362909#discussion_r1874570533
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/plyara/default.nix b/pkgs/development/python-modules/plyara/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  ply,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "plyara";
> +  version = "2.1.1";
> +  pyproject = true;
> +

```suggestion

  disabled = pythonOlder "3.10";

```
A nice to have for those still using older Python versions
