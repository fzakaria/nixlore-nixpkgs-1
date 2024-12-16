From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] Add newdawn pkgs
Date: Mon, 16 Dec 2024 23:59:54 +0000
Message-ID: <364975.rc1887724129@nixpkgs.nixlore.dev>
In-Reply-To: <364975.patch.5dab7571fa4d@nixpkgs.nixlore.dev>
References: <364975@nixpkgs.nixlore.dev> <364975.patch.5dab7571fa4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364975#discussion_r1887724129
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vo/vocab/package.nix b/pkgs/by-name/vo/vocab/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +  python3Packages,
> +  translate,
> +}:
> +python3Packages.buildPythonPackage {
> +  pname = "vocab";
> +  version = "1.0.0";
> +  propagagedBuildInputs = [ translate ];
> +  buildInputs = with python3Packages; [ setuptools ];

```suggestion
  build-system = with python3Packages; [ setuptools ];
```
