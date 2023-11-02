From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] watchdogd: init at 4.0; add module
Date: Thu, 02 Nov 2023 21:38:57 +0000
Message-ID: <264552.rc1380810782@nixpkgs.nixlore.dev>
In-Reply-To: <264552.rc1378359552@nixpkgs.nixlore.dev>
References: <264552@nixpkgs.nixlore.dev> <264552.rc1378359552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264552#discussion_r1380810782
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/watchdogd.nix b/nixos/modules/services/monitoring/watchdogd.nix
> @@ -0,0 +1,128 @@
> [...]
> +
> +    filenr = mkPluginOpts "filenr";
> +    loadavg = mkPluginOpts "loadavg";
> +    meminfo = mkPluginOpts "meminfo";
> +  };
> +
> +  config = mkIf cfg.enable {
> +    environment.systemPackages = [ cfg.package ];

Okay! Feel free to mark as resolved :grin:
