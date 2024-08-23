From: "VuiMuich" <VuiMuich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termusic: 0.9.0 -> 0.9.1, fix build
Date: Fri, 23 Aug 2024 11:33:48 +0000
Message-ID: <334860.c2306902475@nixpkgs.nixlore.dev>
In-Reply-To: <334860@nixpkgs.nixlore.dev>
References: <334860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334860#issuecomment-2306902475
X-GitHub-Login: VuiMuich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am working on the update, but I get this error, which I cannot figure out yet, how to solve:
```
error: the listed checksum of `/build/termusic-0.9.1-vendor.tar.gz/soundtouch-ffi/src/lib.rs` has changed:
expected: 49b1a2fa7698edd0b89328daff83a96284c1874bb1b35a06e17aaf6194b035d0
actual:   b367ac09c56ffb5751ee62afbf46ddd23c65adcff8812e702ebc59bc7e44dd6a

directory sources are not intended to be edited, if modifications are required then it is recommended that `[patch]` is used with a forked copy of the source
```
I am trying now to build with `doCheck = false` to see if the build basically works.
