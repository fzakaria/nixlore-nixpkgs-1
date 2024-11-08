From: "dvishal485" <dvishal485@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libfprint-focaltech-2808-a658: init at 1.94.4
Date: Fri, 08 Nov 2024 20:00:22 +0000
Message-ID: <354311.rc1835000656@nixpkgs.nixlore.dev>
In-Reply-To: <354311.rc1834482038@nixpkgs.nixlore.dev>
References: <354311@nixpkgs.nixlore.dev> <354311.rc1834482038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354311#discussion_r1835000656
X-GitHub-Login: dvishal485
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libfprint-focaltech-2808-a658/package.nix b/pkgs/by-name/li/libfprint-focaltech-2808-a658/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +
> +    Name: libfprint-2
> +    Description: Generic C API for fingerprint reader access
> +    Version: ${version}
> +    Requires: gio-unix-2.0 >= 2.56, gobject-2.0 >= 2.56
> +    Libs: -L${pout}/lib -lfprint-2
> +    Cflags: -I${pout}/include/libfprint-2
> +  '';

Added comment in code for this.
https://github.com/dvishal485/nixpkgs/blob/f0049ab9acb78f5f36c5b5446141d68870e7b798/pkgs/by-name/li/libfprint-focaltech-2808-a658/package.nix#L63
