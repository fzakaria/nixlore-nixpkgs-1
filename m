From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/linkwarden: init module, linkwarden: init at 2.13.0
Date: Sun, 24 Aug 2025 17:36:01 +0000
Message-ID: <347353.rc2296746848@nixpkgs.nixlore.dev>
In-Reply-To: <347353.rc2273490421@nixpkgs.nixlore.dev>
References: <347353@nixpkgs.nixlore.dev> <347353.rc2273490421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347353#discussion_r2296746848
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/linkwarden.nix b/nixos/modules/services/web-apps/linkwarden.nix
> @@ -0,0 +1,295 @@
> [...]
> +    Type = "simple";
> +    Restart = "on-failure";
> +    RestartSec = 3;
> +
> +    EnvironmentFile = cfg.environmentFile;
> +    StateDirectory = "linkwarden";
> +    CacheDirectory = "linkwarden";
> +    User = cfg.user;

Sorry I won't be able to help anymore as I don't participate into this project any longer. Hope you'll find someone to review your PR.
