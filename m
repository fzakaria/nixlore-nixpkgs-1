From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rtl_fm_streamer: init at unstable-2021-06-08
Date: Wed, 05 Jun 2024 06:46:07 +0000
Message-ID: <316841.rc1627076415@nixpkgs.nixlore.dev>
In-Reply-To: <316841.rc1626671788@nixpkgs.nixlore.dev>
References: <316841@nixpkgs.nixlore.dev> <316841.rc1626671788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316841#discussion_r1627076415
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rt/rtl_fm_streamer/package.nix b/pkgs/by-name/rt/rtl_fm_streamer/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  ];
> +
> +  buildInputs = [
> +    libusb1
> +    libev
> +  ];
> +
> +  cmakeFlags = lib.optional stdenv.isLinux [

> Redundant, since the package is limited to `platforms.linux`?

Hmm maybe it shouldn't be limited, let's see what ofborg says about the darwin platforms.
