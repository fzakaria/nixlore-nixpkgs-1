From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwarden-desktop: add aarch64-linux support
Date: Sat, 26 Oct 2024 17:38:32 +0000
Message-ID: <351355.rc1817895598@nixpkgs.nixlore.dev>
In-Reply-To: <351355.patch.1dd2806ccf8c@nixpkgs.nixlore.dev>
References: <351355@nixpkgs.nixlore.dev> <351355.patch.1dd2806ccf8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351355#discussion_r1817895598
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitwarden-desktop/package.nix b/pkgs/by-name/bi/bitwarden-desktop/package.nix
> @@ -1,4 +1,5 @@
> -{ lib
> +{ stdenv

Please insert `stdenv` into sorted position (lib can remain at the top because it will always be needed).
