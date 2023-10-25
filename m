From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openssl_3: 3.0.11 -> 3.0.12; openssl_3_1: 3.1.3 -> 3.1.4
Date: Wed, 25 Oct 2023 08:48:16 +0000
Message-ID: <263150.c1778801785@nixpkgs.nixlore.dev>
In-Reply-To: <263150@nixpkgs.nixlore.dev>
References: <263150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263150#issuecomment-1778801785
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to build on x86_64-darwin.

Any specific dependencies I should test? This run should've already tested important ones like cURL for the Darwin stdenv.

Result of `nixpkgs-review pr 263150` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  10 packages built:

- openssl_3
- openssl_3.bin (openssl_3.bin.bin ,openssl_3.bin.dev ,openssl_3.bin.doc ,openssl_3.bin.man)
- openssl_3.dev (openssl_3.dev.bin ,openssl_3.dev.dev ,openssl_3.dev.doc ,openssl_3.dev.man)
- openssl_3.doc (openssl_3.doc.bin ,openssl_3.doc.dev ,openssl_3.doc.doc ,openssl_3.doc.man)
- openssl_3.man (openssl_3.man.bin ,openssl_3.man.dev ,openssl_3.man.doc ,openssl_3.man.man)
- openssl_3_1
- openssl_3_1.bin (openssl_3_1.bin.bin ,openssl_3_1.bin.dev ,openssl_3_1.bin.doc ,openssl_3_1.bin.man)
- openssl_3_1.dev (openssl_3_1.dev.bin ,openssl_3_1.dev.dev ,openssl_3_1.dev.doc ,openssl_3_1.dev.man)
- openssl_3_1.doc (openssl_3_1.doc.bin ,openssl_3_1.doc.dev ,openssl_3_1.doc.doc ,openssl_3_1.doc.man)
- openssl_3_1.man (openssl_3_1.man.bin ,openssl_3_1.man.dev ,openssl_3_1.man.doc ,openssl_3_1.man.man)
