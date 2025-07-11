From: "naminx" <naminx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] ExpressVPN 3.52.0.2 -> 5.0.1.11498
Date: Fri, 11 Jul 2025 11:35:26 +0000
Message-ID: <392292.rc2200492447@nixpkgs.nixlore.dev>
In-Reply-To: <392292.rc2191775389@nixpkgs.nixlore.dev>
References: <392292@nixpkgs.nixlore.dev> <392292.rc2191775389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392292#discussion_r2200492447
X-GitHub-Login: naminx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/expressvpn.nix b/nixos/modules/services/networking/expressvpn.nix
> @@ -5,21 +5,21 @@
> [...]
>  {
> -  options.services.expressvpn.enable = lib.mkOption {
> +  options.services.expressvpn-service.enable = lib.mkOption {
>      type = lib.types.bool;
>      default = false;
>      description = ''
> -      Enable the ExpressVPN daemon.
> +      Enable the ExpressVPN daemon service.

> I think "daemon" already implies "service".

Agree. I will fix this in the next commit.
