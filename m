From: "Rutherther" <Rutherther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mautrix-meta: init at 0.2.0
Date: Thu, 28 Mar 2024 20:22:15 +0000
Message-ID: <296718.rc1543604175@nixpkgs.nixlore.dev>
In-Reply-To: <296718.rc1542123554@nixpkgs.nixlore.dev>
References: <296718@nixpkgs.nixlore.dev> <296718.rc1542123554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296718#discussion_r1543604175
X-GitHub-Login: Rutherther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/mautrix-meta.nix b/nixos/modules/services/matrix/mautrix-meta.nix
> @@ -0,0 +1,210 @@
> [...]
> +
> +with lib;
> +
> +let
> +  cfg = config.services.mautrix-meta;
> +  fullDataDir = "/var/lib/${cfg.dataDir}";
> +  relativeDataDir = cfg.dataDir;
> +  pkg = cfg.package;



Agreed, implemented, thank you.
