From: "flurie" <flurie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] bazel 7.1 -> 7.3
Date: Fri, 13 Sep 2024 21:01:00 +0000
Message-ID: <338264.c2350181427@nixpkgs.nixlore.dev>
In-Reply-To: <338264@nixpkgs.nixlore.dev>
References: <338264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338264#issuecomment-2350181427
X-GitHub-Login: flurie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

from the aarch64-linux build:
```
error: hash mismatch in fixed-output derivation '/nix/store/w4kwzvvy0ngy54qy90ia5rj15j2nv8zv-bazelDeps.drv':
         specified: sha256-GjktM25K4OPrww1o9jB38h0FwJrcJo7TR0x0owZV9I0=
            got:    sha256-ERcet2zqL0hiz+CTeqrZ8+2olqEv9XLygQ27JBmnE5k=
error: 1 dependencies of derivation '/nix/store/fgknxni0qcbgkbbqgmm7i0bls37j8zqf-bazel-7.3.1.drv' failed to build
```

So it appears there is also some part of this that is platform-dependent. I may be able to spin up an aarch64-linux machine to figure out the discrepancy.
