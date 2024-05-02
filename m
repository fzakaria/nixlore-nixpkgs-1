From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] igvm-tooling: init at 1.5.0
Date: Thu, 02 May 2024 12:51:27 +0000
Message-ID: <308467.rc1587585994@nixpkgs.nixlore.dev>
In-Reply-To: <308467.patch.b7222e491d2c@nixpkgs.nixlore.dev>
References: <308467@nixpkgs.nixlore.dev> <308467.patch.b7222e491d2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308467#discussion_r1587585994
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ig/igvm-tooling/package.nix b/pkgs/by-name/ig/igvm-tooling/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +    # remove once https://github.com/microsoft/igvm-tooling/pull/53 is merged
> +    (fetchpatch {
> +      name = "0001-setup.py-remove-unused-libclang-dependency.patch";
> +      url = "https://github.com/microsoft/igvm-tooling/commit/7182e925de9b5e9f5c8c3a3ce6e3942a92506064.patch";
> +      sha256 = "sha256-tcVxcuLxknyEdo2YjeHOqSG9xQna8US+YyvlcfX+Htw=";
> +      stripLen = 1;
> +    })
> +    # remove once https://github.com/microsoft/igvm-tooling/pull/54 is merged

Please add a comment per patch what it does and why it is needed.
