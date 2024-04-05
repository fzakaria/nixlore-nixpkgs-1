From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] incus: 0.7.0 -> 6.0.0, add lts
Date: Fri, 05 Apr 2024 14:30:50 +0000
Message-ID: <301712.rc1553760541@nixpkgs.nixlore.dev>
In-Reply-To: <301712.patch.dce92a3114d4@nixpkgs.nixlore.dev>
References: <301712@nixpkgs.nixlore.dev> <301712.patch.dce92a3114d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301712#discussion_r1553760541
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/incus.nix b/nixos/modules/virtualisation/incus.nix
> @@ -109,7 +109,7 @@ in
>          {command}`incus` command line tool, among others.
>        '';
>  
> -      package = lib.mkPackageOption pkgs "incus" { };

not sure if we should make the default depend on system.stateVersion, so below 24.05 it defaults to non lts
