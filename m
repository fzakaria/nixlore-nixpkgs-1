From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bump signal export to 3.2.2
Date: Thu, 07 Nov 2024 13:04:31 +0000
Message-ID: <353086.rc1832647846@nixpkgs.nixlore.dev>
In-Reply-To: <353086.patch.1bae375e38b8@nixpkgs.nixlore.dev>
References: <353086@nixpkgs.nixlore.dev> <353086.patch.1bae375e38b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353086#discussion_r1832647846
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

```suggestion
```
`buildPythonPackage` sets `meta.platforms` by default.
