From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloud26: 26.0.11 -> 26.0.12, nextcloud27: 27.1.6 -> 27.1.7, nextcloudPackages: update
Date: Fri, 01 Mar 2024 17:07:31 +0000
Message-ID: <292615.rc1509276642@nixpkgs.nixlore.dev>
In-Reply-To: <292615.patch.1c7cd26c04f1@nixpkgs.nixlore.dev>
References: <292615@nixpkgs.nixlore.dev> <292615.patch.1c7cd26c04f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292615#discussion_r1509276642
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nextcloud/packages/26.json b/pkgs/servers/nextcloud/packages/26.json
> @@ -140,18 +140,18 @@
> [...]
>        "agpl"
>      ]
>    },
>    "maps": {
> -    "sha256": "1gyxg5xp4mpdrw8630nqcf5yk8cs7a0kvfik2q01p05d533phc4d",
> -    "url": "https://github.com/nextcloud/maps/releases/download/v1.2.0/maps-1.2.0.tar.gz",
> +    "sha256": "049hrp79fj1bp9nk9isjrk427k238974x7gsj68jplxfrgq3sdkz",
> +    "url": "https://github.com/nextcloud/maps/releases/download/v1.2.0-2-nightly/maps-1.2.0-2-nightly.tar.gz",

This probably shouldn't have happened. I'll revert it manually.
