From: "ascendbeing" <ascendbeing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zfs-kernel-2.3.0: not possible to build using kernel 6.13
Date: Thu, 06 Feb 2025 11:56:30 +0000
Message-ID: <378790.c2639621161@nixpkgs.nixlore.dev>
In-Reply-To: <378790@nixpkgs.nixlore.dev>
References: <378790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/378790#issuecomment-2639621161
X-GitHub-Login: ascendbeing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Fyi according ZFS 2.3.0 release
> 
> Seems like it's no longer true after [openzfs/zfs#16831](https://github.com/openzfs/zfs/pull/16831) 🎉

only if the nixos building procres is based on either a) that commit b) https://github.com/openzfs/zfs/pull/17026#issuecomment-2637622045 if it's bassd on >= that or HEAD.

most likely it ain't
