From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bump signal export to 3.2.2
Date: Mon, 18 Nov 2024 13:53:29 +0000
Message-ID: <353086.rc1846628549@nixpkgs.nixlore.dev>
In-Reply-To: <353086.rc1832647846@nixpkgs.nixlore.dev>
References: <353086@nixpkgs.nixlore.dev> <353086.rc1832647846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353086#discussion_r1846628549
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sqlcipher3/default.nix b/pkgs/development/python-modules/sqlcipher3/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    openssl
> +  ];
> +
> +  meta = with lib; {
> +    mainProgram = "sqlcipher3";
> +    homepage = "https://github.com/coleifer/sqlcipher3";
> +    description = "Python 3 bindings for SQLCipher";
> +    platforms = platforms.unix;

It is the dream2nix documentation, not the nixpkgs one.
The nixpkgs documentation is [here](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#using-pythonimportscheck-using-pythonimportscheck). (or [rendered one](https://nixos.org/manual/nixpkgs/unstable/#python))

Unfortunately, `meta` is not mentioned, but the implementation is here.
https://github.com/NixOS/nixpkgs/blob/f93401eeed99c853c8c92158555dcc17eae4d914/pkgs/development/interpreters/python/mk-python-derivation.nix#L326-L330
