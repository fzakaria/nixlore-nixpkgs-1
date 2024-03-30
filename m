From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextcloud-notify_push: 0.6.9 -> 0.6.10
Date: Sat, 30 Mar 2024 11:42:21 +0000
Message-ID: <298348.rc1545305324@nixpkgs.nixlore.dev>
In-Reply-To: <298348.rc1544976853@nixpkgs.nixlore.dev>
References: <298348@nixpkgs.nixlore.dev> <298348.rc1544976853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298348#discussion_r1545305324
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nextcloud/packages/27.json b/pkgs/servers/nextcloud/packages/27.json
> @@ -150,8 +150,8 @@
>      ]
>    },
>    "maps": {
> -    "sha256": "1gyxg5xp4mpdrw8630nqcf5yk8cs7a0kvfik2q01p05d533phc4d",
> -    "url": "https://github.com/nextcloud/maps/releases/download/v1.2.0/maps-1.2.0.tar.gz",
> +    "sha256": "049hrp79fj1bp9nk9isjrk427k238974x7gsj68jplxfrgq3sdkz",
> +    "url": "https://github.com/nextcloud/maps/releases/download/v1.2.0-2-nightly/maps-1.2.0-2-nightly.tar.gz",

We should fix the update script to stop doing that.
