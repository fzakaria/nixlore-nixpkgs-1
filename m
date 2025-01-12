From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtox: 1.17.6 -> 1.18.0, switch to TokTok fork
Date: Sun, 12 Jan 2025 10:08:18 +0000
Message-ID: <370832.rc1912413816@nixpkgs.nixlore.dev>
In-Reply-To: <370832.patch.b10548a102b0@nixpkgs.nixlore.dev>
References: <370832@nixpkgs.nixlore.dev> <370832.patch.b10548a102b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370832#discussion_r1912413816
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/qtox/default.nix b/pkgs/applications/networking/instant-messengers/qtox/default.nix
> @@ -52,17 +49,16 @@ mkDerivation rec {
>      openal
>      pcre
>      qrencode
> +    qt6.qtbase
> +    qt6.qtsvg
>      sqlcipher
>    ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ AVFoundation ];

```suggestion
  ];
```
Very likely not needed.
