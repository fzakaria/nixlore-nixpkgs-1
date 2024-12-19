From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] element-desktop: 1.11.87 -> 1.11.89, element-{web,desktop}: move to pkgs/by-name, format
Date: Thu, 19 Dec 2024 16:28:01 +0000
Message-ID: <365951.rc1892664279@nixpkgs.nixlore.dev>
In-Reply-To: <365951.patch.1d5dcb8bed58@nixpkgs.nixlore.dev>
References: <365951@nixpkgs.nixlore.dev> <365951.patch.1d5dcb8bed58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365951#discussion_r1892664279
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/el/element-desktop/keytar/default.nix b/pkgs/by-name/el/element-desktop/keytar/default.nix
> @@ -39,8 +37,8 @@ stdenv.mkDerivation rec {
>    buildInputs =
>      lib.optionals (!stdenv.hostPlatform.isDarwin) [ libsecret ]
>      ++ lib.optionals stdenv.hostPlatform.isDarwin [
> -      Security
> -      AppKit
> +      stdenv.Security
> +      stdenv.AppKit
>      ];

You can just remove them here, too.
