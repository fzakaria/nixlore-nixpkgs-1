From: "surfaceflinger" <surfaceflinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boot.zfs.extraPools doesn't work after merge of #352391
Date: Fri, 13 Dec 2024 19:24:22 +0000
Message-ID: <364995.c2542103470@nixpkgs.nixlore.dev>
In-Reply-To: <364995@nixpkgs.nixlore.dev>
References: <364995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/364995#issuecomment-2542103470
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diffed both builds and the entire `/etc/systemd/system/zfs-import.target.requires/` directory is missing after merge

`/etc/systemd/system/zfs-import-*.service@` files do exist on both builds
