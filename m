From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextcloud: update apps, move notify_push app into `nextcloud-notify_push` package
Date: Wed, 05 Feb 2025 18:50:54 +0000
Message-ID: <379558.rc1943495336@nixpkgs.nixlore.dev>
In-Reply-To: <379558.rc1942980527@nixpkgs.nixlore.dev>
References: <379558@nixpkgs.nixlore.dev> <379558.rc1942980527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379558#discussion_r1943495336
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nextcloud/packages/29.json b/pkgs/servers/nextcloud/packages/29.json
> @@ -90,9 +90,9 @@
>      ]
>    },
>    "forms": {
> -    "hash": "sha256-J2xGGZ4fEUwpWeEi3swdr9bwl4iBgltHGxo9Bi+Tdus=",
> -    "url": "https://github.com/nextcloud-releases/forms/releases/download/v4.3.5/forms-v4.3.5.tar.gz",
> -    "version": "4.3.5",
> +    "hash": "sha256-Fso4vxcn+4lCuWpgPMmp4dUMMeDaZrXne3CCnt4p7Rg=",
> +    "url": "https://github.com/nextcloud-releases/forms/releases/download/v4.3.6/forms-v4.3.6.tar.gz",

It's part of the commit moving the notify_push app rather than the one updating all apps.
