From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloudPackages: add oidc_login
Date: Fri, 21 Jun 2024 10:12:16 +0000
Message-ID: <316928.rc1648755563@nixpkgs.nixlore.dev>
In-Reply-To: <316928.rc1647465553@nixpkgs.nixlore.dev>
References: <316928@nixpkgs.nixlore.dev> <316928.rc1647465553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316928#discussion_r1648755563
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nextcloud/packages/29.json b/pkgs/servers/nextcloud/packages/29.json
> @@ -130,8 +130,8 @@
>      ]
>    },
>    "maps": {
> -    "sha256": "1gqms3rrdpjmpb1h5d72b4lwbvsl8p10zwnkhgnsmvfcf93h3r1c",
> -    "url": "https://github.com/nextcloud/maps/releases/download/v1.4.0/maps-1.4.0.tar.gz",
> +    "sha256": "18gln06hgljgnr90ki95nl7b8986ivf3cymr6hajilszlr77hk22",
> +    "url": "https://github.com/nextcloud/maps/releases/download/v1.4.0-1-nightly/maps-1.4.0-1-nightly.tar.gz",
>      "version": "1.4.0",

There is already a note, though maybe it should be clearer:

https://github.com/NixOS/nixpkgs/blob/448ded81f2784cb8826ca787b554afcfb5ae7954/pkgs/servers/nextcloud/packages/README.md?plain=1#L32
