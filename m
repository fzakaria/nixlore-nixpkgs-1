From: "ryan4yin" <ryan4yin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/victoriametrics: harden systemd unit, add more options.
Date: Thu, 24 Oct 2024 10:41:48 +0000
Message-ID: <350737.rc1814735239@nixpkgs.nixlore.dev>
In-Reply-To: <350737.rc1813754242@nixpkgs.nixlore.dev>
References: <350737@nixpkgs.nixlore.dev> <350737.rc1813754242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350737#discussion_r1814735239
X-GitHub-Login: ryan4yin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -355,6 +355,7 @@ in
>        rstudio-server = 324;
>        localtimed = 325;
>        automatic-timezoned = 326;
> +      victoriametrics = 328;

OK, I’ve reverted the changes to ids.nix and switched back to using DynamicUser.
