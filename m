From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pbxproj: init at 4.2.1
Date: Fri, 16 Aug 2024 09:07:46 +0000
Message-ID: <335001.rc1719575281@nixpkgs.nixlore.dev>
In-Reply-To: <335001.patch.d5d0be443808@nixpkgs.nixlore.dev>
References: <335001@nixpkgs.nixlore.dev> <335001.patch.d5d0be443808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335001#discussion_r1719575281
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pbxproj/default.nix b/pkgs/development/python-modules/pbxproj/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +  docopt,
> +  openstep-parser,
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "pbxproj";
> +  version = "4.2.0";
> +  format = "setuptools";

```suggestion
  pyproject = true;
```

this will use pypa infra to build packages

https://nixos.org/manual/nixpkgs/unstable/#buildpythonpackage-parameters
