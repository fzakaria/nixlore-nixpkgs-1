From: "DavHau" <DavHau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/iso-image: Compress squashfs with zstd 19
Date: Wed, 04 Sep 2024 20:40:37 +0000
Message-ID: <338652.c2329938058@nixpkgs.nixlore.dev>
In-Reply-To: <338652@nixpkgs.nixlore.dev>
References: <338652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338652#issuecomment-2329938058
X-GitHub-Login: DavHau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about using `zstd -T $NIX_BUILD_CORES`? That can provide another 10x speedup depending on your cores.
