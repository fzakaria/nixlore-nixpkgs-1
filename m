From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zig.hook: support zig 0.12; ncdu: 2.3 -> 2.4, bump zig to 0.12
Date: Sat, 27 Apr 2024 15:53:39 +0000
Message-ID: <307243.rc1581850609@nixpkgs.nixlore.dev>
In-Reply-To: <307243.rc1581848929@nixpkgs.nixlore.dev>
References: <307243@nixpkgs.nixlore.dev> <307243.rc1581848929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307243#discussion_r1581850609
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ncdu/default.nix b/pkgs/tools/misc/ncdu/default.nix
> @@ -2,23 +2,23 @@
>  , stdenv
>  , fetchurl
>  , ncurses
> -, zig_0_11
> +, zig_0_12

I've checked `doc/hooks/zig.section.md` and `pkgs/top-level/all-packages.nix`, It seems no other package use `zig = zig_0_1*`.
