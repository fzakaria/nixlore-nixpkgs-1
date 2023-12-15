From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextcloudPackages.apps: update & init phonetrack
Date: Fri, 15 Dec 2023 17:12:51 +0000
Message-ID: <274433.rc1428226129@nixpkgs.nixlore.dev>
In-Reply-To: <274433.patch.6e2493e7f8f8@nixpkgs.nixlore.dev>
References: <274433@nixpkgs.nixlore.dev> <274433.patch.6e2493e7f8f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274433#discussion_r1428226129
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nextcloud/packages/26.json b/pkgs/servers/nextcloud/packages/26.json
> @@ -180,9 +180,9 @@
> [...]
>    },
>    "notify_push": {
> -    "sha256": "0lwyy1pnyfw464vab1v5k8q0rgarrj5w12cf1nsywjaafb8y1ym0",
> -    "url": "https://github.com/nextcloud-releases/notify_push/releases/download/v0.6.5/notify_push-v0.6.5.tar.gz",
> -    "version": "0.6.5",
> +    "sha256": "1by9qw9bsf48cyczhfxpz9ifrg2dayvcn26m309dicqgjqkz91hd",
> +    "url": "https://github.com/nextcloud-releases/notify_push/releases/download/v0.6.6/notify_push-v0.6.6.tar.gz",
> +    "version": "0.6.6",

`pkgs.nextcloud-notify_push` should be updated at the same time
