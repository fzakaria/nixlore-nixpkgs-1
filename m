From: "laalsaas" <laalsaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zathura-pdf-mupdf: 0.4.2 -> 0.4.3
Date: Sun, 07 Jul 2024 00:00:48 +0000
Message-ID: <325136.rc1667496335@nixpkgs.nixlore.dev>
In-Reply-To: <325136.patch.4723bca08244@nixpkgs.nixlore.dev>
References: <325136@nixpkgs.nixlore.dev> <325136.patch.4723bca08244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325136#discussion_r1667496335
X-GitHub-Login: laalsaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/mupdf/default.nix b/pkgs/applications/misc/mupdf/default.nix
> @@ -165,14 +165,17 @@ stdenv.mkDerivation rec {
>      Cflags: -I\''${includedir}
>      EOF
>  
> +    ln -s $out/lib/libmupdf.so.24.5 $out/lib/libmupdf.so

There might be a more elegant way of doing this
