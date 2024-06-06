From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rtl_fm_streamer: init at unstable-2021-06-08
Date: Thu, 06 Jun 2024 12:34:31 +0000
Message-ID: <316841.rc1629452711@nixpkgs.nixlore.dev>
In-Reply-To: <316841.rc1626671788@nixpkgs.nixlore.dev>
References: <316841@nixpkgs.nixlore.dev> <316841.rc1626671788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316841#discussion_r1629452711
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

> Seems to fail on `x86_64-darwin`.

Thanks for noticing :+1:, marked as broken.
