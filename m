From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zram: add compression algorithms to option enum
Date: Tue, 16 Apr 2024 20:22:05 +0000
Message-ID: <302973.r2004532553@nixpkgs.nixlore.dev>
In-Reply-To: <302973@nixpkgs.nixlore.dev>
References: <302973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302973#pullrequestreview-2004532553
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See these options as well now for me too.

```
$ cat /sys/devices/virtual/block/zram0/comp_algorithm
lzo lzo-rle lz4 lz4hc 842 [zstd]
```

Could update the description to include the new variants, and an entry for `842`?

Also need to rebase on top of the `mdDoc` removal
