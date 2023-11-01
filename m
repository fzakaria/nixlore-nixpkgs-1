From: "flandweber" <flandweber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloudPackages: added e2e app
Date: Wed, 01 Nov 2023 12:58:34 +0000
Message-ID: <263332.rc1378768059@nixpkgs.nixlore.dev>
In-Reply-To: <263332.rc1375923660@nixpkgs.nixlore.dev>
References: <263332@nixpkgs.nixlore.dev> <263332.rc1375923660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263332#discussion_r1378768059
X-GitHub-Login: flandweber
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

because nextcloud 26 is still on 12.5: https://apps.nextcloud.com/apps/end_to_end_encryption

The generate.sh script added those lines automatically (See [README.md](https://github.com/NixOS/nixpkgs/tree/master/pkgs/servers/nextcloud/packages))
