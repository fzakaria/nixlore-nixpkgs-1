From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/getaddrinfo: init
Date: Tue, 10 Jun 2025 11:53:10 +0000
Message-ID: <413986.rc2137684602@nixpkgs.nixlore.dev>
In-Reply-To: <413986.rc2137671056@nixpkgs.nixlore.dev>
References: <413986@nixpkgs.nixlore.dev> <413986.rc2137671056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413986#discussion_r2137684602
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/gai-conf.nix b/nixos/modules/config/gai-conf.nix
> @@ -0,0 +1,120 @@
> +{
> +  pkgs,
> +  lib,
> +  config,
> +  ...
> +}:
> +let
> +  cfg = config.networking.gaiConf;

Yes, that makes sense.

I'll also describe the purpose of this option in the `release.notes` to ensure users know that `gai.conf` can be defined by the `getaddressinfo` module.
