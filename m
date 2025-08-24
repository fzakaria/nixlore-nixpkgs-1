From: "ruffsl" <ruffsl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/linkwarden: init module, linkwarden: init at 2.13.0
Date: Sun, 24 Aug 2025 18:06:37 +0000
Message-ID: <347353.rc2296755962@nixpkgs.nixlore.dev>
In-Reply-To: <347353.rc2273490421@nixpkgs.nixlore.dev>
References: <347353@nixpkgs.nixlore.dev> <347353.rc2273490421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347353#discussion_r2296755962
X-GitHub-Login: ruffsl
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

Apologies, I'm new to the community and was skimming through the git history here. I really appreciated reading through your numerous contributions and reviews. Much appreciated @drupol , and all the best!

---

Some more related discussions from another module init for audiobookshelf:

- https://github.com/NixOS/nixpkgs/pull/258012/files#r1341724957
- https://github.com/NixOS/nixpkgs/pull/258012
- https://github.com/NixOS/nixpkgs/pull/245184#issuecomment-1740589609
