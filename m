From: "BonusPlay" <BonusPlay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/beszel: init
Date: Tue, 07 Oct 2025 20:24:06 +0000
Message-ID: <380731.rc2411811277@nixpkgs.nixlore.dev>
In-Reply-To: <380731.rc2405327345@nixpkgs.nixlore.dev>
References: <380731@nixpkgs.nixlore.dev> <380731.rc2405327345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380731#discussion_r2411811277
X-GitHub-Login: BonusPlay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/beszel-hub.nix b/nixos/modules/services/monitoring/beszel-hub.nix
> @@ -0,0 +1,108 @@
> [...]
> +
> +      serviceConfig = {
> +        ExecStart = ''
> +          ${cfg.package}/bin/beszel-hub serve --http='${cfg.host}:${toString cfg.port}'
> +        '';
> +
> +        EnvironmentFile = cfg.environmentFile;
> +        WorkingDirectory = cfg.dataDir;

fixed.
