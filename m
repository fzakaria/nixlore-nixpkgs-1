From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/netbird: harden and extend options
Date: Tue, 13 Feb 2024 07:38:38 +0000
Message-ID: <287236.rc1487341119@nixpkgs.nixlore.dev>
In-Reply-To: <287236.rc1484582067@nixpkgs.nixlore.dev>
References: <287236@nixpkgs.nixlore.dev> <287236.rc1484582067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287236#discussion_r1487341119
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/netbird.nix b/nixos/modules/services/networking/netbird.nix
> @@ -1,171 +1,383 @@
> [...]
> -  config,
> -  lib,
> -  pkgs,
> -  ...
> +{ config
> +, lib
> +, pkgs
> +, ...

this is what `nixpkgs-fmt` does, as far as i remember the code should be formatted with it?
