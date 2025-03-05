From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rofi: add IME support
Date: Wed, 05 Mar 2025 20:54:50 +0000
Message-ID: <387135.rc1982172271@nixpkgs.nixlore.dev>
In-Reply-To: <387135.patch.5e38027890fa@nixpkgs.nixlore.dev>
References: <387135@nixpkgs.nixlore.dev> <387135.patch.5e38027890fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387135#discussion_r1982172271
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/rofi/default.nix b/pkgs/applications/misc/rofi/default.nix
> @@ -23,6 +23,9 @@
>    check,
>    glib,
>    buildPackages,
> +
> +  imeSupport ? false,

dunno its impact on closure size but if it's not too much I would say we could always use ime. 
It's 2025 and IME + wayland should be defaults IMO.
