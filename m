From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: use makeBinaryWrapper instead of makeShellWrapper
Date: Wed, 11 Sep 2024 03:10:30 +0000
Message-ID: <340951.r2295167999@nixpkgs.nixlore.dev>
In-Reply-To: <340951@nixpkgs.nixlore.dev>
References: <340951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340951#pullrequestreview-2295167999
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 340951 -p openssl -p openssl_3 -p openssl_3_2 -p openssl_3_3` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  18 packages built:

- openssl
- openssl.bin (openssl.bin.bin ,openssl.bin.debug ,openssl.bin.dev ,openssl.bin.doc ,openssl.bin.man)
- openssl.debug (openssl.debug.bin ,openssl.debug.debug ,openssl.debug.dev ,openssl.debug.doc ,openssl.debug.man)
- openssl.dev (openssl.dev.bin ,openssl.dev.debug ,openssl.dev.dev ,openssl.dev.doc ,openssl.dev.man)
- openssl.doc (openssl.doc.bin ,openssl.doc.debug ,openssl.doc.dev ,openssl.doc.doc ,openssl.doc.man)
- openssl.man (openssl.man.bin ,openssl.man.debug ,openssl.man.dev ,openssl.man.doc ,openssl.man.man)
- openssl_3_2
- openssl_3_2.bin (openssl_3_2.bin.bin ,openssl_3_2.bin.debug ,openssl_3_2.bin.dev ,openssl_3_2.bin.doc ,openssl_3_2.bin.man)
- openssl_3_2.debug (openssl_3_2.debug.bin ,openssl_3_2.debug.debug ,openssl_3_2.debug.dev ,openssl_3_2.debug.doc ,openssl_3_2.debug.man)
- openssl_3_2.dev (openssl_3_2.dev.bin ,openssl_3_2.dev.debug ,openssl_3_2.dev.dev ,openssl_3_2.dev.doc ,openssl_3_2.dev.man)
- openssl_3_2.doc (openssl_3_2.doc.bin ,openssl_3_2.doc.debug ,openssl_3_2.doc.dev ,openssl_3_2.doc.doc ,openssl_3_2.doc.man)
- openssl_3_2.man (openssl_3_2.man.bin ,openssl_3_2.man.debug ,openssl_3_2.man.dev ,openssl_3_2.man.doc ,openssl_3_2.man.man)
- openssl_3_3
- openssl_3_3.bin (openssl_3_3.bin.bin ,openssl_3_3.bin.debug ,openssl_3_3.bin.dev ,openssl_3_3.bin.doc ,openssl_3_3.bin.man)
- openssl_3_3.debug (openssl_3_3.debug.bin ,openssl_3_3.debug.debug ,openssl_3_3.debug.dev ,openssl_3_3.debug.doc ,openssl_3_3.debug.man)
- openssl_3_3.dev (openssl_3_3.dev.bin ,openssl_3_3.dev.debug ,openssl_3_3.dev.dev ,openssl_3_3.dev.doc ,openssl_3_3.dev.man)
- openssl_3_3.doc (openssl_3_3.doc.bin ,openssl_3_3.doc.debug ,openssl_3_3.doc.dev ,openssl_3_3.doc.doc ,openssl_3_3.doc.man)
- openssl_3_3.man (openssl_3_3.man.bin ,openssl_3_3.man.debug ,openssl_3_3.man.dev ,openssl_3_3.man.doc ,openssl_3_3.man.man)

Reviewed-by: philiptaron <philiptaron@users.noreply.github.com>
