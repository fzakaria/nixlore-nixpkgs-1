From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python311 packages for stable diffusion
Date: Fri, 19 Apr 2024 15:48:58 +0000
Message-ID: <305326.rc1572577261@nixpkgs.nixlore.dev>
In-Reply-To: <305326.patch.b4566c080eeb@nixpkgs.nixlore.dev>
References: <305326@nixpkgs.nixlore.dev> <305326.patch.b4566c080eeb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305326#discussion_r1572577261
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/objprint/default.nix b/pkgs/development/python-modules/objprint/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  version = "0.2.3";
> +  format = "pyproject";
> +
> +  src = fetchFromGitHub {
> +    owner = "gaogaotiantian";
> +    repo = "objprint";
> +    rev = "${version}";
> +    sha256 = "sha256-IGYjDdi3JzYk53ITVOhVnm9EDsa+4HXSVtVUE3wQWTo=";

```suggestion
    hash = "sha256-IGYjDdi3JzYk53ITVOhVnm9EDsa+4HXSVtVUE3wQWTo=";
```
