From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] immich: 1.117.0 -> 1.118.1
Date: Thu, 17 Oct 2024 00:28:27 +0000
Message-ID: <348890.rc1803953082@nixpkgs.nixlore.dev>
In-Reply-To: <348890.rc1802407141@nixpkgs.nixlore.dev>
References: <348890@nixpkgs.nixlore.dev> <348890.rc1802407141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348890#discussion_r1803953082
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/immich.nix b/nixos/modules/services/web-apps/immich.nix
> @@ -91,7 +91,7 @@ in
>      };
>      port = mkOption {
>        type = types.port;
> -      default = 3001;

I agree that a stateVersion change would likely be too heavy. But I do wonder what the benefit of changing the port at all is. The upstream port choice really has no bearing on what we use in NixOS so I would have just left what was originally assigned.

That being said I also used `config.services.immich.port` in my config so it won't be a bother for me. But in general I would avoid changing things that don't need changing.

Either way too late now. But may be useful for future changes of similar nature.
