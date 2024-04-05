From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] incus: 0.7.0 -> 6.0.0, add lts
Date: Fri, 05 Apr 2024 15:05:05 +0000
Message-ID: <301712.rc1553825181@nixpkgs.nixlore.dev>
In-Reply-To: <301712.rc1553760541@nixpkgs.nixlore.dev>
References: <301712@nixpkgs.nixlore.dev> <301712.rc1553760541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301712#discussion_r1553825181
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

but it will diverge at some point in time. the idea here is to not suddenly throw people on the lts path.
