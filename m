From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] monophony: init at 2.3.0
Date: Wed, 25 Oct 2023 14:24:50 +0000
Message-ID: <263242.rc1371863172@nixpkgs.nixlore.dev>
In-Reply-To: <263242.rc1371095494@nixpkgs.nixlore.dev>
References: <263242@nixpkgs.nixlore.dev> <263242.rc1371095494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263242#discussion_r1371863172
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mpris-server/default.nix b/pkgs/development/python-modules/mpris-server/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +, pydbus
> +, pygobject3
> +, unidecode
> +, setuptools
> +,
> +}:
> +buildPythonPackage rec {
> +  pname = "mpris-server";

named mpris_server on authors github page. https://github.com/alexdelorenzo/mpris_server I don't know why the name is different on PyPI in the docs it is always `mpris_server`.

`pip install mpris_server` works but `nix-shell -p python3.withPackages(p: [p.mpris_server])` will not.
