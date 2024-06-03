From: "dawidd6" <dawidd6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/systemd: link user-generators
Date: Mon, 03 Jun 2024 09:28:36 +0000
Message-ID: <316168.rc1624110803@nixpkgs.nixlore.dev>
In-Reply-To: <316168.rc1623644837@nixpkgs.nixlore.dev>
References: <316168@nixpkgs.nixlore.dev> <316168.rc1623644837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316168#discussion_r1624110803
X-GitHub-Login: dawidd6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
> @@ -503,16 +503,16 @@ in
>      environment.systemPackages = [ cfg.package ];
>  
>      environment.etc = let
> -      # generate contents for /etc/systemd/system-${type} from attrset of links and packages
> -      hooks = type: links: pkgs.runCommand "system-${type}" {
> +      # generate contents for /etc/systemd/${scope}-${type} from attrset of links and packages

Done according to your preference :smile:
