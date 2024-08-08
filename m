From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_python312Packages.homf:_1.0.0_=E2=86=92_1.1.1?=
Date: Thu, 08 Aug 2024 12:58:05 +0000
Message-ID: <333211.rc1709441548@nixpkgs.nixlore.dev>
In-Reply-To: <333211.patch.73fb7b0557f1@nixpkgs.nixlore.dev>
References: <333211@nixpkgs.nixlore.dev> <333211.patch.73fb7b0557f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333211#discussion_r1709441548
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/homf/default.nix b/pkgs/development/python-modules/homf/default.nix
> @@ -1,28 +1,33 @@
> [...]
> -    hash = "sha256-PU5VjBIVSMupTBh/qvVuZSFWpBbJOylCR02lONn9/qw=";
> +    hash = "sha256-fDH6uJ2d/Jsnuudv+Qlv1tr3slxOJWh7b4smGS32n9A=";
>    };
>  
> -  build-system = [ hatchling ];
> +  build-system = [
> +    hatchling
> +    versionCheckHook

I'd put the latter in `nativeBuildInputs`.
