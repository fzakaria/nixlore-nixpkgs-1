From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/release-combined: drop ZFS+i686 from blockers
Date: Mon, 23 Oct 2023 15:52:04 +0000
Message-ID: <262951.c1775506345@nixpkgs.nixlore.dev>
In-Reply-To: <262951@nixpkgs.nixlore.dev>
References: <262951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262951#issuecomment-1775506345
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Shouldn't we keep the x86_64 version in the channel blockers?

We should verify we are talking about a ZFS root test and not a ZFS boot test.

ZFS boot tests are unmaintained as of now because not too many people have the right expertise to maintain ZFS drivers in GRUB I imagine (or efifs whatever).
