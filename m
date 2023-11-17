From: "atalii" <atalii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.python-ldap: 3.4.3 -> 3.4.4
Date: Fri, 17 Nov 2023 23:32:55 +0000
Message-ID: <268179.rc1397989865@nixpkgs.nixlore.dev>
In-Reply-To: <268179.patch.31a8e9236733@nixpkgs.nixlore.dev>
References: <268179@nixpkgs.nixlore.dev> <268179.patch.31a8e9236733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268179#discussion_r1397989865
X-GitHub-Login: atalii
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

It may be best to get rid of these comments? All this information is present in the arguments to buildPythonPackage, as far as I can tell.
