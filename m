From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [python-updates] 2023/12/02 major updates (python312Packages, pythonRuntimeDepsCheckHook)
Date: Sat, 02 Dec 2023 17:54:16 +0000
Message-ID: <271586.rc1412846371@nixpkgs.nixlore.dev>
In-Reply-To: <271586.rc1412846227@nixpkgs.nixlore.dev>
References: <271586@nixpkgs.nixlore.dev> <271586.rc1412846227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271586#discussion_r1412846371
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/psycopg/default.nix b/pkgs/development/python-modules/psycopg/default.nix
> @@ -50,14 +50,6 @@ let
>        libpq = "${postgresql.lib}/lib/libpq${stdenv.hostPlatform.extensions.sharedLibrary}";
>        libc = "${stdenv.cc.libc}/lib/libc.so.6";
>      })
> -
> -    (fetchpatch {

Fixed in 1327fd5accf1ae5ebee90a17023077fea352a8f5
