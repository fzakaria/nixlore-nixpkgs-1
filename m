From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stlink-tool: init at 0-unstable-2020-06-10
Date: Wed, 17 Jan 2024 14:59:54 +0000
Message-ID: <262387.rc1455789514@nixpkgs.nixlore.dev>
In-Reply-To: <262387.rc1369647882@nixpkgs.nixlore.dev>
References: <262387@nixpkgs.nixlore.dev> <262387.rc1369647882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262387#discussion_r1455789514
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/stlink-tool/default.nix b/pkgs/development/tools/misc/stlink-tool/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  };
> +
> +  buildInputs = [ libusb1 ];
> +  nativeBuildInputs = [ pkg-config ];
> +
> +  preBuild = ''
> +    NIX_CFLAGS_COMPILE="-Wno-uninitialized $NIX_CFLAGS_COMPILE"
> +  '';

No.
