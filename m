From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] treewide/nixos: remove `with lib;` part 9
Date: Thu, 26 Dec 2024 10:16:09 +0000
Message-ID: <361257.rc1897821645@nixpkgs.nixlore.dev>
In-Reply-To: <361257.patch.1f08f283306d@nixpkgs.nixlore.dev>
References: <361257@nixpkgs.nixlore.dev> <361257.patch.1f08f283306d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361257#discussion_r1897821645
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/shairport-sync.nix b/nixos/modules/services/networking/shairport-sync.nix
> @@ -27,36 +24,34 @@ in
>          '';
>        };
>  
> -      package = lib.options.mkPackageOption pkgs "shairport-sync" { };

Same
