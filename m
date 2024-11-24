From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] angryoxide: init at 0.8.28
Date: Sun, 24 Nov 2024 13:28:54 +0000
Message-ID: <329021.rc1855450948@nixpkgs.nixlore.dev>
In-Reply-To: <329021.rc1855438280@nixpkgs.nixlore.dev>
References: <329021@nixpkgs.nixlore.dev> <329021.rc1855438280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329021#discussion_r1855450948
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/angryoxide/package.nix b/pkgs/by-name/an/angryoxide/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +    [
> +      libxkbcommon
> +      sqlite
> +      zlib
> +    ]
> +    ++ lib.optionals stdenv.isDarwin [
> +      darwin.apple_sdk.frameworks.AppKit
> +    ]

not needed for sure
