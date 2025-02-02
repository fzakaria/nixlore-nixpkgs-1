From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shadowsocks-rust: 1.21.2 -> 1.22.0
Date: Sun, 02 Feb 2025 14:09:09 +0000
Message-ID: <378613.rc1938500587@nixpkgs.nixlore.dev>
In-Reply-To: <378613.patch.4fe1365eba1b@nixpkgs.nixlore.dev>
References: <378613@nixpkgs.nixlore.dev> <378613.patch.4fe1365eba1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378613#discussion_r1938500587
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/shadowsocks-rust/default.nix b/pkgs/tools/networking/shadowsocks-rust/default.nix
> @@ -1,26 +1,40 @@
> [...]
> -  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [ openssl ]
> -    ++ lib.optionals stdenv.hostPlatform.isDarwin [ Security CoreServices ];
> +  buildInputs =
> +    lib.optionals stdenv.hostPlatform.isLinux [ openssl ]
> +    ++ lib.optionals stdenv.hostPlatform.isDarwin [
> +      Security
> +      CoreServices
> +    ];

```suggestion
```
These lines can be dropped.
