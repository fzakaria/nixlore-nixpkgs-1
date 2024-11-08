From: "dvishal485" <dvishal485@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libfprint-focaltech-2808-a658: init at 1.94.4
Date: Fri, 08 Nov 2024 18:53:28 +0000
Message-ID: <354311.rc1834905693@nixpkgs.nixlore.dev>
In-Reply-To: <354311.rc1834478432@nixpkgs.nixlore.dev>
References: <354311@nixpkgs.nixlore.dev> <354311.rc1834478432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354311#discussion_r1834905693
X-GitHub-Login: dvishal485
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libfprint-focaltech-2808-a658/package.nix b/pkgs/by-name/li/libfprint-focaltech-2808-a658/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +  pkg-config,
> +  autoPatchelfHook,
> +}:
> +
> +# https://discourse.nixos.org/t/request-for-libfprint-port-for-2808-a658/55474
> +stdenv.mkDerivation rec {
> +  pname = "libfprint-focaltech-2808-a658";
> +  libso = "libfprint-2.so.2.0.0";

Moved out `libso` out of derivation. Is that all for this?
