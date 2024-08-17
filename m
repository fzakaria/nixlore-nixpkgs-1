From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.openstep-parser: init at 2.0.1
Date: Sat, 17 Aug 2024 10:09:37 +0000
Message-ID: <335100.rc1720752176@nixpkgs.nixlore.dev>
In-Reply-To: <335100.patch.0cdca2f803ff@nixpkgs.nixlore.dev>
References: <335100@nixpkgs.nixlore.dev> <335100.patch.0cdca2f803ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335100#discussion_r1720752176
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openstep-parser/default.nix b/pkgs/development/python-modules/openstep-parser/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "kronenthaler";
> +    repo = "openstep-parser";
> +    rev = "refs/tags/2.0.0";
> +    hash = "sha256-xBxbSKiF6zVTwZGGjPADx1LkhQjX2VHZsct/xf3rkTs=";
> +  };
> +
> +  nativeBuildInputs = [ setuptools ];

```suggestion
  build-system = [ setuptools ];
```
see https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#buildpythonpackage-parameters-buildpythonpackage-parameters
