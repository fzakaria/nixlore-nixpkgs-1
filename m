From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] darling-dmg: 1.0.4+git20200427 -> 1.0.4-unstable-2023-07-26
Date: Tue, 09 Jul 2024 14:33:40 +0000
Message-ID: <323877.c2217898882@nixpkgs.nixlore.dev>
In-Reply-To: <323877@nixpkgs.nixlore.dev>
References: <323877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323877#issuecomment-2217898882
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not familiar with the package enough to know if there's some expected out of derivation requirement...
```bash
./results/darling-dmg/bin/darling-dmg
dyld[75590]: Library not loaded: /usr/local/lib/libfuse.2.dylib
  Referenced from: <5F4BD456-6488-3220-A79C-B8D8E0F85B3F> /nix/store/qbbpysy6y9bw5p4r4ay3r71svcc19iz3-darling-dmg-1.0.4-unstable-2023-07-26/bin/darling-dmg
  Reason: tried: '/usr/local/lib/libfuse.2.dylib' (no such file), '/System/Volumes/Preboot/Cryptexes/OS/usr/local/lib/libfuse.2.dylib' (no such file), '/usr/local/lib/libfuse.2.dylib' (no such file), '/usr/lib/libfuse.2.dylib' (no such file, not in dyld cache)
Abort trap: 6
```
