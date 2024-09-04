From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/iso-image: Compress squashfs with zstd 19
Date: Wed, 04 Sep 2024 22:25:10 +0000
Message-ID: <338652.c2330257912@nixpkgs.nixlore.dev>
In-Reply-To: <338652@nixpkgs.nixlore.dev>
References: <338652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338652#issuecomment-2330257912
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DavHau `mksquashfs` is already parallel with `-processors $NIX_BUILD_CORES`.
