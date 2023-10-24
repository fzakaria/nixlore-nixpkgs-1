From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netbox: fix psycopg dependency
Date: Tue, 24 Oct 2023 15:49:01 +0000
Message-ID: <263168.rc1370438463@nixpkgs.nixlore.dev>
In-Reply-To: <263168.patch.e293b32aac8b@nixpkgs.nixlore.dev>
References: <263168@nixpkgs.nixlore.dev> <263168.patch.e293b32aac8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263168#discussion_r1370438463
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/netbox/generic.nix b/pkgs/servers/web-apps/netbox/generic.nix
> @@ -57,7 +57,7 @@
>          markdown-include
>          netaddr
>          pillow
> -        psycopg2
> +        psycopg

Won't this break netbox_3_5, which people could still want to migrate from?
