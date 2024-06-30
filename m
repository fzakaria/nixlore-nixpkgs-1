From: "CaptainJawZ" <CaptainJawZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] shiori: 1.5.5 -> 1.7.0
Date: Sun, 30 Jun 2024 17:28:56 +0000
Message-ID: <307123.rc1660222454@nixpkgs.nixlore.dev>
In-Reply-To: <307123.rc1660153152@nixpkgs.nixlore.dev>
References: <307123@nixpkgs.nixlore.dev> <307123.rc1660153152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307123#discussion_r1660222454
X-GitHub-Login: CaptainJawZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/shiori.nix b/nixos/tests/shiori.nix
> @@ -1,80 +1,79 @@
> -import ./make-test-python.nix ({ pkgs, lib, ...}:
> +import ./make-test-python.nix ({ pkgs, lib, ... }:

ah sorry! I restored this file and didn't intended to bring it in the commit, this sneaked through me.
