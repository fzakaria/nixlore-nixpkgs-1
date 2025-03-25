From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.11] parallel-disk-usage: 0.10.0 -> 0.11.0
Date: Tue, 25 Mar 2025 22:07:25 +0000
Message-ID: <393008.c2752659290@nixpkgs.nixlore.dev>
In-Reply-To: <393008@nixpkgs.nixlore.dev>
References: <393008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393008#issuecomment-2752659290
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Previous version builds successfully for x86_64-darwin, this one doesn't: (at least on ofborg)

```
  = note: Undefined symbols for architecture x86_64:
            "_kCFURLVolumeAvailableCapacityForImportantUsageKey", referenced from:
                sysinfo::unix::apple::disk::with_autorelease::h7ef6a3d0b3015462 in libsysinfo-98f29155c9cba461.rlib(sysinfo-98f29155c9cba461.sysinfo.c595e724e5e948d4-cgu.08.rcgu.o)
          ld: symbol(s) not found for architecture x86_64
          clang-16: error: linker command failed with exit code 1 (use -v to see invocation)
```
