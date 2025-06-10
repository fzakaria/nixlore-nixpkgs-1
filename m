From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/getaddrinfo: init
Date: Tue, 10 Jun 2025 11:45:43 +0000
Message-ID: <413986.rc2137671056@nixpkgs.nixlore.dev>
In-Reply-To: <413986@nixpkgs.nixlore.dev>
References: <413986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413986#discussion_r2137671056
X-GitHub-Login: mweinelt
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

```suggestion
  cfg = config.networking.getaddressinfo;
```

All modules are about configuring things, so we should probably use the function name as context. No further input from me though.
