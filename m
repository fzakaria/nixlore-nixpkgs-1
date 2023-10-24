From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netbox: fix psycopg dependency
Date: Tue, 24 Oct 2023 15:50:52 +0000
Message-ID: <263168.rc1370440826@nixpkgs.nixlore.dev>
In-Reply-To: <263168.rc1370438463@nixpkgs.nixlore.dev>
References: <263168@nixpkgs.nixlore.dev> <263168.rc1370438463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263168#discussion_r1370440826
X-GitHub-Login: xanderio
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

Unsure, the netbox_3_5 tests don't evaluate as they are eol. I need to figure out how I can run them.
