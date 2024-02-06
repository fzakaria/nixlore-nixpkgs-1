From: "caarlos0" <caarlos0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] overseerr: init at 1.33.2
Date: Tue, 06 Feb 2024 16:41:12 +0000
Message-ID: <278526.rc1480207354@nixpkgs.nixlore.dev>
In-Reply-To: <278526.rc1479273027@nixpkgs.nixlore.dev>
References: <278526@nixpkgs.nixlore.dev> <278526.rc1479273027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278526#discussion_r1480207354
X-GitHub-Login: caarlos0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/overseerr.nix b/nixos/modules/services/misc/overseerr.nix
> @@ -0,0 +1,64 @@
> [...]
> +  meta.maintainers = [ maintainers.caarlos0 ];
> +
> +  options.services.overseerr = {
> +    enable = mkEnableOption (mdDoc ''
> +      Request management and media discovery tool for the Plex ecosystem
> +    '');
> +
> +    openFirewall = mkOption {

I saw that some other services have this option too... I can change it though, either way is fine to me.

I think the diff is that if you only use it locally, there's no need to open the port
