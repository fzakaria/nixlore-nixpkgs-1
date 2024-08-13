From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] compressDrv and compressDrvWeb follow up
Date: Tue, 13 Aug 2024 22:34:17 +0000
Message-ID: <332752.rc1716025863@nixpkgs.nixlore.dev>
In-Reply-To: <332752.patch.4cc5dee048cb@nixpkgs.nixlore.dev>
References: <332752@nixpkgs.nixlore.dev> <332752.patch.4cc5dee048cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332752#discussion_r1716025863
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/compress-drv/web.nix b/pkgs/build-support/compress-drv/web.nix
> @@ -1,7 +1,8 @@
>  {
> -  zopfli,
>    brotli,
>    compressDrv,
> +  lib,

Putting `lib` in the middle just looks super odd to me. Nothing wrong with it, I guess.
