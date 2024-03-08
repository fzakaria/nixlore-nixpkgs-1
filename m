From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313: 3.13.0a3 -> 3.13.0a5
Date: Fri, 08 Mar 2024 04:35:29 +0000
Message-ID: <289190.c1985025216@nixpkgs.nixlore.dev>
In-Reply-To: <289190@nixpkgs.nixlore.dev>
References: <289190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289190#issuecomment-1985025216
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It will be fixed in 3.13.0a5. https://github.com/python/cpython/issues/115737

For 3.13.0a4, we need [this patch](https://github.com/python/cpython/commit/074bbec9c4911da1d1155e56bd1693665800b814).
```
(fetchpatch {
  url = "https://github.com/python/cpython/commit/074bbec9c4911da1d1155e56bd1693665800b814.patch";
  hash = "sha256-7H0f54GVXkPsQs1VS8mbyw/9fXYACmJ3TKya6ZXVGhE=";
 })
```
