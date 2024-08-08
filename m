From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_python312Packages.homf:_1.0.0_=E2=86=92_1.1.1?=
Date: Thu, 08 Aug 2024 13:08:01 +0000
Message-ID: <333211.rc1709461901@nixpkgs.nixlore.dev>
In-Reply-To: <333211.rc1709441548@nixpkgs.nixlore.dev>
References: <333211@nixpkgs.nixlore.dev> <333211.rc1709441548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333211#discussion_r1709461901
X-GitHub-Login: nicoonoclaste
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

Done, and squashed the checks together.

PS: Also reworded the commit messages to comply with the `python*Packages.*` attr path
