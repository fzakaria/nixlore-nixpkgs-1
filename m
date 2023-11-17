From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.python-ldap: 3.4.3 -> 3.4.4
Date: Fri, 17 Nov 2023 23:41:47 +0000
Message-ID: <268179.rc1397995328@nixpkgs.nixlore.dev>
In-Reply-To: <268179.rc1397989865@nixpkgs.nixlore.dev>
References: <268179@nixpkgs.nixlore.dev> <268179.rc1397989865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268179#discussion_r1397995328
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-ldap/default.nix b/pkgs/development/python-modules/python-ldap/default.nix
> @@ -2,27 +2,41 @@
> [...]
> -, pythonAtLeast
>  , pythonOlder
> -, pytestCheckHook
> +
> +# build-system
> +, setuptools
> +
> +# native dependencies

Same comment style as in the python documentation for nixpkgs, coincidentally contributed by me. https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#buildpythonpackage-function-buildpythonpackage-function

To me organizing them like this is preferable to making it an opaque list without context.
