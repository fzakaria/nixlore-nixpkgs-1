From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitcoind: 28.1 -> 29.0
Date: Mon, 14 Apr 2025 15:29:25 +0000
Message-ID: <398586.rc2042400507@nixpkgs.nixlore.dev>
In-Reply-To: <398586.rc2042354311@nixpkgs.nixlore.dev>
References: <398586@nixpkgs.nixlore.dev> <398586.rc2042354311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398586#discussion_r2042400507
X-GitHub-Login: prusnak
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

> configure: error: hexdump is required for tests
> For full logs, run 'nix log /nix/store/3rb4cxm10429fchs2kr9vw8n4h6l8xw4-bitcoind-28.1.drv'.

looks like you are building 28.1 with configure and not 29.0 with cmake
