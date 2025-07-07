From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.sqlite-vec: init at 0.1.6
Date: Mon, 07 Jul 2025 20:54:42 +0000
Message-ID: <420393.rc2190996068@nixpkgs.nixlore.dev>
In-Reply-To: <420393.rc2190928323@nixpkgs.nixlore.dev>
References: <420393@nixpkgs.nixlore.dev> <420393.rc2190928323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420393#discussion_r2190996068
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sqlite-vec/default.nix b/pkgs/development/python-modules/sqlite-vec/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +      url = "https://github.com/asg017/sqlite-vec/commit/608972c9dcbfc7f4583e99fd8de6e5e16da11081.patch";
> +      hash = "sha256-8dfw7zs7z2FYh8DoAxurMYCDMOheg8Zl1XGcPw1A1BM=";
> +      stripLen = 1;
> +    })
> +  ];
> +
> +  postPatch = ''
> +    # This is the actual `sourceRoot` post-`fetchpatch`

@drupol moved the comment out and reworded. Went back and tested the various combinations of `sourceRoot` and `stripLen` again to no avail.
