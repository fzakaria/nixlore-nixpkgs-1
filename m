From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] [DO NOT MERGE] Temporary Plasma 6 integration branch
Date: Fri, 24 Nov 2023 23:34:01 +0000
Message-ID: <266868.rc1404676280@nixpkgs.nixlore.dev>
In-Reply-To: <266868.rc1403463103@nixpkgs.nixlore.dev>
References: <266868@nixpkgs.nixlore.dev> <266868.rc1403463103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266868#discussion_r1404676280
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qca/default.nix b/pkgs/development/libraries/qca/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  buildInputs = [ openssl qtbase qt5compat ];
> +  nativeBuildInputs = [ cmake pkg-config ];
> +
> +  dontWrapQtApps = true;
> +
> +  # tells CMake to use this CA bundle file if it is accessible
> +  preConfigure = "export QC_CERTSTORE_PATH=/etc/ssl/certs/ca-certificates.crt";

This was just moved from the source file, I don't want to do style changes here.
