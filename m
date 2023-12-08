From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wifi-qr: init at 2023-09-30
Date: Fri, 08 Dec 2023 05:06:46 +0000
Message-ID: <266102.rc1419930800@nixpkgs.nixlore.dev>
In-Reply-To: <266102.patch.a5d50308633d@nixpkgs.nixlore.dev>
References: <266102@nixpkgs.nixlore.dev> <266102.patch.a5d50308633d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266102#discussion_r1419930800
X-GitHub-Login: h7x4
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

Hope you don't mind me commenting on the version again.

While the release of `0.3` was made at 30th of September, I see you're pointing to a commit made the same day 9 commits ahead. To follow the (seemingly new) convention, it should probably be versioned at `0.3-unstable-2023-09-30`.
