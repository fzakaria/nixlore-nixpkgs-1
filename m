From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive: 2024.20241027 -> 2024.20241210
Date: Mon, 09 Dec 2024 04:55:31 +0000
Message-ID: <363301.c2526890849@nixpkgs.nixlore.dev>
In-Reply-To: <363301@nixpkgs.nixlore.dev>
References: <363301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363301#issuecomment-2526890849
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: hash mismatch in fixed-output derivation '/nix/store/q37lxnbyhz8b4ic3phyyr2zs4hs6i4c8-asymptote-2.94.src.tgz.drv':
         specified: sha256-nZtcb6fg+848HlT+sl4tUdKMT+d5jyTHbNyugpGo6mY=
            got:    sha256-dvAPkWoYn+oL64O0rD+GIX2skQdx5p75WXGXn4ZUv2c=
```

Need to bump `texlive.bin.asymptote`.
