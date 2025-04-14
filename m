From: "0xB10C" <0xB10C@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitcoind: 28.1 -> 29.0
Date: Mon, 14 Apr 2025 16:13:57 +0000
Message-ID: <398586.rc2042475731@nixpkgs.nixlore.dev>
In-Reply-To: <398586.rc2042354311@nixpkgs.nixlore.dev>
References: <398586@nixpkgs.nixlore.dev> <398586.rc2042354311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398586#discussion_r2042475731
X-GitHub-Login: 0xB10C
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/bitcoin/default.nix b/pkgs/applications/blockchains/bitcoin/default.nix
> @@ -2,7 +2,7 @@
>    lib,
>    stdenv,
>    fetchurl,
> -  autoreconfHook,
> +  cmake,
>    pkg-config,
>    installShellFiles,
>    util-linux,

Indeed :facepalm: forgot that I had switched branches
