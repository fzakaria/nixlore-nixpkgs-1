From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wifi-qr: init at 2023-09-30
Date: Fri, 08 Dec 2023 14:06:37 +0000
Message-ID: <266102.rc1420495240@nixpkgs.nixlore.dev>
In-Reply-To: <266102.rc1419930800@nixpkgs.nixlore.dev>
References: <266102@nixpkgs.nixlore.dev> <266102.rc1419930800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266102#discussion_r1420495240
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wifi-qr/package.nix b/pkgs/by-name/wi/wifi-qr/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +, qrencode
> +, stdenvNoCC
> +, xdg-utils
> +, zbar
> +}:
> +stdenvNoCC.mkDerivation {
> +  pname = "wifi-qr";
> +  version = "unstable-2023-09-30";

Ah yes, I just learned that we changed the way to do unstable versions. Fixed.
