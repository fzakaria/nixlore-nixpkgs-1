From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.sphinx-jsonschema: init at 1.19.1
Date: Thu, 31 Oct 2024 07:20:38 +0000
Message-ID: <352098.rc1823916254@nixpkgs.nixlore.dev>
In-Reply-To: <352098.rc1823184716@nixpkgs.nixlore.dev>
References: <352098@nixpkgs.nixlore.dev> <352098.rc1823184716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352098#discussion_r1823916254
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sphinx-jsonschema/default.nix b/pkgs/development/python-modules/sphinx-jsonschema/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  jsonpointer,
> +  pyyaml,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "sphinx-jsonschema";
> +  version = "1.19.1";
> +

It is the default, yes. But I think it is good to have it anyways, since it shows the packager thought about it.
