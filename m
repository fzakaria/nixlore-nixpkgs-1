From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/*: tag manpage references
Date: Mon, 27 Jan 2025 13:33:46 +0000
Message-ID: <377184.rc1930537093@nixpkgs.nixlore.dev>
In-Reply-To: <377184.patch.953f72e76ec2@nixpkgs.nixlore.dev>
References: <377184@nixpkgs.nixlore.dev> <377184.patch.953f72e76ec2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377184#discussion_r1930537093
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/openafs/client.nix b/nixos/modules/services/network-filesystems/openafs/client.nix
> @@ -73,7 +73,7 @@ in
>            });
>          description = ''
>            This cell's database server records, added to the global
> -          CellServDB. See CellServDB(5) man page for syntax. Ignored when
> +          CellServDB. See {manpage}`CellServDB(5)` man page for syntax. Ignored when

https://man.openbsd.org/OpenBSD-5.2/CellServDB.5

Disappears from the OpenBSD man pages after 5.2 👀
