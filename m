From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/installer: add bpool for grub files in zfsroot test
Date: Mon, 23 Oct 2023 17:45:39 +0000
Message-ID: <262982.c1775706472@nixpkgs.nixlore.dev>
In-Reply-To: <262982@nixpkgs.nixlore.dev>
References: <262982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262982#issuecomment-1775706472
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We could also do `zpool create -o compatibility=grub2 ...` instead. It appears that grub's support for ZFS isn't what changed here; the ZFS feature set enabled by default is now beyond what grub supports.

Can confirm that this works
