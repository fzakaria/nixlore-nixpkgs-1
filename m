From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clpm: remove at 0.4.1
Date: Mon, 01 Apr 2024 21:16:25 +0000
Message-ID: <300732.rc1546855514@nixpkgs.nixlore.dev>
In-Reply-To: <300732.rc1546639609@nixpkgs.nixlore.dev>
References: <300732@nixpkgs.nixlore.dev> <300732.rc1546639609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300732#discussion_r1546855514
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/sbcl/default.nix b/pkgs/development/compilers/sbcl/default.nix
> @@ -19,11 +19,6 @@
> [...]
>  let
>    versionMap = {
> -    # Only kept around for BCLM. Remove once unneeded there.
> -    "2.1.9" = {
> -      sha256 = "189gjqzdz10xh3ybiy4ch1r98bsmkcb4hpnrmggd4y2g5kqnyx4y";
> -    };
> -
>      "2.4.2" = {

... I meant at the top of this file 😂
