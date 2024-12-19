From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] element-desktop: 1.11.87 -> 1.11.89, element-{web,desktop}: move to pkgs/by-name, format
Date: Thu, 19 Dec 2024 16:31:34 +0000
Message-ID: <365951.rc1892673575@nixpkgs.nixlore.dev>
In-Reply-To: <365951.rc1892665027@nixpkgs.nixlore.dev>
References: <365951@nixpkgs.nixlore.dev> <365951.rc1892665027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365951#discussion_r1892673575
X-GitHub-Login: teutat3s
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

Should be done right now.
