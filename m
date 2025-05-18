From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/stage-2-init: support nosuid/nodev mount options for /nix/store
Date: Sun, 18 May 2025 09:59:35 +0000
Message-ID: <406184.rc2094464399@nixpkgs.nixlore.dev>
In-Reply-To: <406184.rc2094204644@nixpkgs.nixlore.dev>
References: <406184@nixpkgs.nixlore.dev> <406184.rc2094204644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406184#discussion_r2094464399
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/stage-2.nix b/nixos/modules/system/boot/stage-2.nix
> @@ -51,14 +61,21 @@ in
>          '';
>        };
>  
> -      readOnlyNixStore = mkOption {

its there, added in line 42
