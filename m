From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zram: add compression algorithms to option enum
Date: Tue, 16 Apr 2024 22:39:29 +0000
Message-ID: <302973.c2060025886@nixpkgs.nixlore.dev>
In-Reply-To: <302973@nixpkgs.nixlore.dev>
References: <302973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302973#issuecomment-2060025886
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Going to merge this as it's an improvement on what was there before.

The type for this option `either (enum [ "842" "lzo" "lzo-rle" "lz4" "lz4hc" "zstd" ]) str;` allows for any arbitrary `str`, so it shouldn't impact any existing configurations.
