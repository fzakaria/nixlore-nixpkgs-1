From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mupdf: 1.23.0 -> 1.23.5; only build and install shared libraries
Date: Tue, 17 Oct 2023 04:19:12 +0000
Message-ID: <261113.rc1361490218@nixpkgs.nixlore.dev>
In-Reply-To: <261113.patch.a0923a3f14cc@nixpkgs.nixlore.dev>
References: <261113@nixpkgs.nixlore.dev> <261113.patch.a0923a3f14cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261113#discussion_r1361490218
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/arcan/arcan/default.nix b/pkgs/desktops/arcan/arcan/default.nix
> @@ -21,6 +21,7 @@
>  , libXfixes
>  , libdrm
>  , libffi
> +, libjpeg

I need this patch!
