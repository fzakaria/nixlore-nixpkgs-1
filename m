From: "theobori" <theobori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] supermariowar: init at 2.0-unstable-2024-06-22
Date: Mon, 24 Jun 2024 19:42:30 +0000
Message-ID: <321668.rc1651533066@nixpkgs.nixlore.dev>
In-Reply-To: <321668.rc1651512025@nixpkgs.nixlore.dev>
References: <321668@nixpkgs.nixlore.dev> <321668.rc1651512025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321668#discussion_r1651533066
X-GitHub-Login: theobori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/supermariowar/package.nix b/pkgs/by-name/su/supermariowar/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +, SDL2_image
> +, SDL2_mixer
> +, zlib
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "supermariowar";
> +  version = "2.0";

Ok, it should be better now, I changed from version `2.0` to `2.0-unstable-2020-10-13`.
