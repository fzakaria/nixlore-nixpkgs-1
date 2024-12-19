From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] element-desktop: 1.11.87 -> 1.11.89, element-{web,desktop}: move to pkgs/by-name, format
Date: Thu, 19 Dec 2024 16:28:16 +0000
Message-ID: <365951.rc1892665027@nixpkgs.nixlore.dev>
In-Reply-To: <365951.patch.1d5dcb8bed58@nixpkgs.nixlore.dev>
References: <365951@nixpkgs.nixlore.dev> <365951.patch.1d5dcb8bed58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365951#discussion_r1892665027
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/el/element-desktop/seshat/default.nix b/pkgs/by-name/el/element-desktop/seshat/default.nix
> @@ -37,7 +36,7 @@ rustPlatform.buildRustPackage rec {
>      yarn
>      fixup-yarn-lock
>    ];
> -  buildInputs = [ sqlcipher ] ++ lib.optional stdenv.hostPlatform.isDarwin CoreServices;
> +  buildInputs = [ sqlcipher ] ++ lib.optional stdenv.hostPlatform.isDarwin stdenv.CoreServices;

```suggestion
  buildInputs = [ sqlcipher ];
```
