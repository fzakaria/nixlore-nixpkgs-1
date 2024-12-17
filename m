From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.systems: introduce toolchain, cc, and bintools attributes
Date: Tue, 17 Dec 2024 03:32:24 +0000
Message-ID: <365057.c2547433272@nixpkgs.nixlore.dev>
In-Reply-To: <365057@nixpkgs.nixlore.dev>
References: <365057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365057#issuecomment-2547433272
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How would Darwin be represented in this taxonomy? ``

Darwin is an odd one

> `toolchain` = `apple`, `cc` = `clang`, `bintools` = `llvm`, `linker` = `ld64`

That is close, the linker defaults to cctools. I don't think we'd support changing these options much outside of Linux. It's just simpler enough to support as is outside of Linux.
