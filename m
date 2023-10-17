From: "lamarios" <lamarios@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] auto-epp: init at 1.2.1
Date: Tue, 17 Oct 2023 10:14:28 +0000
Message-ID: <261378.rc1361870852@nixpkgs.nixlore.dev>
In-Reply-To: <261378.rc1361043832@nixpkgs.nixlore.dev>
References: <261378@nixpkgs.nixlore.dev> <261378.rc1361043832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261378#discussion_r1361870852
X-GitHub-Login: lamarios
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/auto-epp.nix b/nixos/modules/services/hardware/auto-epp.nix
> @@ -0,0 +1,59 @@
> +{ config, lib, pkgs, ... }:
> +with lib;

ok, all addressed except commit splitting, let's see if it's good to go first then i'll split
