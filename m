From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/4]_miniz:_2.2.0_=E2=86=92_3.0.2?=
Date: Sun, 28 Apr 2024 22:11:22 +0000
Message-ID: <307371.rc1582416494@nixpkgs.nixlore.dev>
In-Reply-To: <307371.rc1582001018@nixpkgs.nixlore.dev>
References: <307371@nixpkgs.nixlore.dev> <307371.rc1582001018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307371#discussion_r1582416494
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/miniz/default.nix b/pkgs/development/libraries/miniz/default.nix
> @@ -1,29 +1,40 @@
> [...]
> +    repo = finalAttrs.pname;
> +    rev = finalAttrs.version;
> +    sha256 = "sha256-3J0bkr2Yk+MJXilUqOCHsWzuykySv5B1nepmucvA4hg=";
>    };
> +  passthru.updateScript = nix-update-script {};
>  
> -  nativeBuildInputs = [ cmake ];
> +  nativeBuildInputs = [ cmake validatePkgConfig ];

https://nixos.org/manual/nixpkgs/stable/#ssec-stdenv-dependencies-reference
