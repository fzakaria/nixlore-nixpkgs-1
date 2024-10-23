From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/victoriametrics: harden systemd unit, add more options.
Date: Wed, 23 Oct 2024 22:04:48 +0000
Message-ID: <350737.rc1813754242@nixpkgs.nixlore.dev>
In-Reply-To: <350737@nixpkgs.nixlore.dev>
References: <350737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350737#discussion_r1813754242
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/ids.nix b/nixos/modules/misc/ids.nix
> @@ -355,6 +355,7 @@ in
>        rstudio-server = 324;
>        localtimed = 325;
>        automatic-timezoned = 326;
> +      victoriametrics = 328;

The ids here are mostly for historical reasons. What's the rationale for adding one for victoriametrics?
