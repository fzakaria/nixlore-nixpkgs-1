From: "CnTeng" <CnTeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zotero: fix cubeb init
Date: Wed, 11 Jun 2025 06:26:29 +0000
Message-ID: <415617.rc2139309325@nixpkgs.nixlore.dev>
In-Reply-To: <415617.rc2139290016@nixpkgs.nixlore.dev>
References: <415617@nixpkgs.nixlore.dev> <415617.rc2139290016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415617#discussion_r2139309325
X-GitHub-Login: CnTeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zo/zotero/linux.nix b/pkgs/by-name/zo/zotero/linux.nix
> @@ -57,6 +58,7 @@ stdenv.mkDerivation rec {
>        libgbm
>        pango
>        pciutils
> +      libpulseaudio
>      ]

`cubeb.backendLibs` has been removed. Should I use `cubeb.buildInputs` ?
