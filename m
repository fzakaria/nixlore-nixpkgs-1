From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zig.hook: support zig 0.12; ncdu: 2.3 -> 2.4, bump zig to 0.12
Date: Sat, 27 Apr 2024 15:40:28 +0000
Message-ID: <307243.rc1581848929@nixpkgs.nixlore.dev>
In-Reply-To: <307243.patch.30b521324134@nixpkgs.nixlore.dev>
References: <307243@nixpkgs.nixlore.dev> <307243.patch.30b521324134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307243#discussion_r1581848929
X-GitHub-Login: AndersonTorres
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

```suggestion
, zig
```

Use the top-level to change the default.
