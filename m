From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloudPackages: added e2e app
Date: Wed, 01 Nov 2023 13:14:38 +0000
Message-ID: <263332.rc1378789096@nixpkgs.nixlore.dev>
In-Reply-To: <263332.rc1375923660@nixpkgs.nixlore.dev>
References: <263332@nixpkgs.nixlore.dev> <263332.rc1375923660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263332#discussion_r1378789096
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nextcloud/packages/26.json b/pkgs/servers/nextcloud/packages/26.json
> @@ -49,6 +49,16 @@
>        "agpl"
>      ]
>    },
> +  "end_to_end_encryption": {
> +    "sha256": "19vp0ggllplm84hwaqwn95122hsgfglmlk2lbwlgsjv8d36fv1wr",
> +    "url": "https://github.com/nextcloud-releases/end_to_end_encryption/releases/download/v1.12.5/end_to_end_encryption-v1.12.5.tar.gz",
> +    "version": "1.12.5",

Ah, okay.
