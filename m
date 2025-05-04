From: "CommentatorForAll" <CommentatorForAll@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_python3Packages.pytest-tap:_3.3_=E2=86=92_3.5?=
Date: Sun, 04 May 2025 13:47:45 +0000
Message-ID: <402722.rc2072623080@nixpkgs.nixlore.dev>
In-Reply-To: <402722.rc2072612003@nixpkgs.nixlore.dev>
References: <402722@nixpkgs.nixlore.dev> <402722.rc2072612003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402722#discussion_r2072623080
X-GitHub-Login: CommentatorForAll
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-tap/default.nix b/pkgs/development/python-modules/pytest-tap/default.nix
> @@ -10,29 +11,26 @@
> [...]
>      rev = "v${version}";
> -    sha256 = "R0RSdKTyJYGq+x0+ut4pJEywTGNgGp/ps36ZaH5dyY4=";
> +    hash = "sha256-IuVtH1hrynbFDmz7IZ6vef9bAwl8L1eqR9WYQVL6CCA=";
>    };
>  
> +  build-system = [ hatchling ];
> +
>    buildInputs = [ pytest ];

https://github.com/python-tap/pytest-tap/blob/v3.5/pyproject.toml#L13C1-L14C1
reading again, tox seems to be only a dev dependency -_- (sorry)
but it does always require `tap` which isn't listed here
