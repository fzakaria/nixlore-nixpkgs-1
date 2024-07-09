From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add iroh service
Date: Tue, 09 Jul 2024 19:06:19 +0000
Message-ID: <324648.rc1671026990@nixpkgs.nixlore.dev>
In-Reply-To: <324648.rc1666102731@nixpkgs.nixlore.dev>
References: <324648@nixpkgs.nixlore.dev> <324648.rc1666102731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324648#discussion_r1671026990
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/iroh.nix b/nixos/modules/services/network-filesystems/iroh.nix
> @@ -0,0 +1,275 @@
> +{ config, lib, pkgs, utils, ... }:
> +with lib;

@SuperSandro2000 is the best `nix` linter that i know of 😉
