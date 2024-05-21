From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imgbrd-grabber: 7.10.0 -> 7.12.2
Date: Tue, 21 May 2024 22:09:13 +0000
Message-ID: <312447.rc1609003971@nixpkgs.nixlore.dev>
In-Reply-To: <312447.patch.31c78cbfe6e2@nixpkgs.nixlore.dev>
References: <312447@nixpkgs.nixlore.dev> <312447.patch.31c78cbfe6e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312447#discussion_r1609003971
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/im/imgbrd-grabber/package.nix b/pkgs/by-name/im/imgbrd-grabber/package.nix
> @@ -1,77 +1,72 @@
> [...]
> +    with qt6;
> +    [
> +      qtbase
> +      qtdeclarative
> +      qttools
> +      qtnetworkauth
> +      qtmultimedia
> +    ]

Those are still not correct and should go to buildInputs.
