From: "frederictobiasc" <frederictobiasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules/avahi: Sync module defaults with upstream
Date: Mon, 13 Jan 2025 10:17:28 +0000
Message-ID: <361191.rc1912957986@nixpkgs.nixlore.dev>
In-Reply-To: <361191.rc1882313570@nixpkgs.nixlore.dev>
References: <361191@nixpkgs.nixlore.dev> <361191.rc1882313570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361191#discussion_r1912957986
X-GitHub-Login: frederictobiasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/avahi-daemon.nix b/nixos/modules/services/networking/avahi-daemon.nix
> @@ -202,22 +202,22 @@ in
>  
>        workstation = lib.mkOption {
>          type = lib.types.bool;
> -        default = false;
> +        default = true;
>          description = ''
>            Whether to register a service of type "_workstation._tcp" on the local LAN.
>          '';

As with hinfo, I updated it. Thanks for pointing it out.
