From: "juliendiot42" <juliendiot42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rofi-emoji: fix missing dependencies `xdotools` `wtype`
Date: Wed, 27 Mar 2024 00:42:07 +0000
Message-ID: <299158.rc1540290791@nixpkgs.nixlore.dev>
In-Reply-To: <299158.rc1539306287@nixpkgs.nixlore.dev>
References: <299158@nixpkgs.nixlore.dev> <299158.rc1539306287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299158#discussion_r1540290791
X-GitHub-Login: juliendiot42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/rofi-emoji/default.nix b/pkgs/applications/misc/rofi-emoji/default.nix
> @@ -55,6 +63,8 @@ stdenv.mkDerivation rec {
>      wl-clipboard
>      xclip
>      xsel
> +    xdotool
> +    wtype

Indeed, those are only runtime dependencies I guess.  
I removed them from `nativeBuildInputs`.
