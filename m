From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/release-combined: drop ZFS+i686 from blockers
Date: Mon, 23 Oct 2023 15:53:55 +0000
Message-ID: <262951.c1775509624@nixpkgs.nixlore.dev>
In-Reply-To: <262951@nixpkgs.nixlore.dev>
References: <262951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262951#issuecomment-1775509624
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you want to keep some x86_64 version in channel blockers, it needs to be fixed first.  This one fails now (`nixosTests.zfs.installer`, on all platforms, as I wrote).
