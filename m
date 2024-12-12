From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules/avahi: Sync module defaults with upstream
Date: Thu, 12 Dec 2024 14:56:43 +0000
Message-ID: <361191.rc1882313120@nixpkgs.nixlore.dev>
In-Reply-To: <361191.patch.12c3e679d6e3@nixpkgs.nixlore.dev>
References: <361191@nixpkgs.nixlore.dev> <361191.patch.12c3e679d6e3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361191#discussion_r1882313120
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/avahi-daemon.nix b/nixos/modules/services/networking/avahi-daemon.nix
> @@ -175,25 +175,25 @@ in
> [...]
>        addresses = lib.mkOption {
>          type = lib.types.bool;
> -        default = false;
> +        default = true;
>          description = "Whether to register mDNS address records for all local IP addresses.";
>        };
>  
>        hinfo = lib.mkOption {

This is by default no https://github.com/avahi/avahi/blob/1dade81cbf4d3e3f49784e44e543cd77046c79df/man/avahi-daemon.conf.5.xml.in#L252-L259
