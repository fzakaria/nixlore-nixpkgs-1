From: "crimeminister" <crimeminister@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add iroh service
Date: Tue, 09 Jul 2024 15:49:31 +0000
Message-ID: <324648.rc1670770632@nixpkgs.nixlore.dev>
In-Reply-To: <324648.rc1666102731@nixpkgs.nixlore.dev>
References: <324648@nixpkgs.nixlore.dev> <324648.rc1666102731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324648#discussion_r1670770632
X-GitHub-Login: crimeminister
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/iroh.nix b/nixos/modules/services/network-filesystems/iroh.nix
> @@ -0,0 +1,275 @@
> +{ config, lib, pkgs, utils, ... }:
> +with lib;

I started with a copy/paste from elsewhere (mea culpa), seems as though I may have picked up some anachronisms. Is there a linter or repository of heuristics for good module development that you happen to know of?
