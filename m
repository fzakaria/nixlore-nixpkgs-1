From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.glyphslib: 6.10.3 -> 6.11.0
Date: Sun, 22 Jun 2025 17:54:59 +0000
Message-ID: <419016.rc2160417719@nixpkgs.nixlore.dev>
In-Reply-To: <419016.patch.f03c9c2ec1a1@nixpkgs.nixlore.dev>
References: <419016@nixpkgs.nixlore.dev> <419016.patch.f03c9c2ec1a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419016#discussion_r2160417719
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/glyphslib/default.nix b/pkgs/development/python-modules/glyphslib/default.nix
> @@ -17,15 +17,15 @@
> [...]
>      owner = "googlefonts";
>      repo = "glyphsLib";
>      tag = "v${version}";
> -    hash = "sha256-DLyWuFrAwc/ElGFjLxWY4RihwlQ143AUnWBzzJttZT4=";
> +    hash = "sha256-hJLJ30ZT6uRSVTUi6XPGyn9fncy1A1hvhgRKTL9a2gs=";
>    };
>  
>    nativeBuildInputs = [ setuptools-scm ];

```suggestion
  build-system = [ setuptools-scm ];
```
