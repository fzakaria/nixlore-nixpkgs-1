From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/release-combined: drop ZFS+i686 from blockers
Date: Mon, 23 Oct 2023 14:51:54 +0000
Message-ID: <262951.c1775384320@nixpkgs.nixlore.dev>
In-Reply-To: <262951@nixpkgs.nixlore.dev>
References: <262951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262951#issuecomment-1775384320
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't remove [tests themselves](https://hydra.nixos.org/eval/1800832?filter=nixos.tests.zfs.installer).  It only makes their failures not blocking the big channels.  (`nixos-unstable` and later `nixos-23.11`, etc.)
