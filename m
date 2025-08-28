From: "ahoneybun" <ahoneybun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/linkwarden: init module, linkwarden: init at 2.13.0
Date: Thu, 28 Aug 2025 16:11:38 +0000
Message-ID: <347353.rc2307897232@nixpkgs.nixlore.dev>
In-Reply-To: <347353.rc2273490421@nixpkgs.nixlore.dev>
References: <347353@nixpkgs.nixlore.dev> <347353.rc2273490421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347353#discussion_r2307897232
X-GitHub-Login: ahoneybun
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

9/10 I see projects using the username for the service like jellyfin, immich, navidrome as examples. I think it is fine personally.
