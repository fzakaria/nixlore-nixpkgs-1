From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.systems: introduce toolchain, cc, and bintools attributes
Date: Tue, 17 Dec 2024 05:15:05 +0000
Message-ID: <365057.c2547525620@nixpkgs.nixlore.dev>
In-Reply-To: <365057@nixpkgs.nixlore.dev>
References: <365057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365057#issuecomment-2547525620
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It’s currently `cctools`, but I’m suggesting it ought to be `ld64` since that’s the actual linker being used.

Oh gotcha

> Given that there are other linkers available for Darwin (such as `lld` and `emerald`), it would be nice if changing the linker also worked for Darwin

Yeah, I can make that happen once I start making the linker attribute work separately from bintools in my follow up PR.

> I assume changing `cc` to `gcc` is also expected to work?

It should, I'm not sure whether it actually does work as intended.

> Is that potentially an alternative to using `gccStdenv`?

It can be, it applies through everything using `stdenv` rather than an explicit stdenv.
