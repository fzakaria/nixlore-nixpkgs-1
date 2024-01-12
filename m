From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alvr: init at 20.6.1
Date: Fri, 12 Jan 2024 09:00:59 +0000
Message-ID: <275926.rc1450086608@nixpkgs.nixlore.dev>
In-Reply-To: <275926@nixpkgs.nixlore.dev>
References: <275926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275926#discussion_r1450086608
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/alvr.nix b/nixos/modules/programs/alvr.nix
> @@ -0,0 +1,33 @@
> +{ config, pkgs, lib, ... }:

I do not think this module is usable unless you include it in `nixos/modules/module-list.nix`
