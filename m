From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Standardise and make dataDir option more accessible -- audiobookshelf.nix
Date: Fri, 04 Jul 2025 19:54:18 +0000
Message-ID: <419253.rc2186050262@nixpkgs.nixlore.dev>
In-Reply-To: <419253.patch.57bfe41ecc35@nixpkgs.nixlore.dev>
References: <419253@nixpkgs.nixlore.dev> <419253.patch.57bfe41ecc35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419253#discussion_r2186050262
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/audiobookshelf.nix b/nixos/modules/services/web-apps/audiobookshelf.nix
> @@ -68,7 +68,7 @@ in
>          User = cfg.user;
>          Group = cfg.group;
>          StateDirectory = cfg.dataDir;

This would break the StateDirectory usage here.
