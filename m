From: "MaxWipfli" <MaxWipfli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unreproducible Package: nmap
Date: Mon, 11 Aug 2025 21:51:57 +0000
Message-ID: <393521.c3177005346@nixpkgs.nixlore.dev>
In-Reply-To: <393521@nixpkgs.nixlore.dev>
References: <393521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393521#issuecomment-3177005346
X-GitHub-Login: MaxWipfli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce the package on `x86-64_linux`, on both https://github.com/NixOS/nixpkgs/commit/98a569ad0ced54b1651b645076f2763c29d5253d (from the original issue) and https://github.com/NixOS/nixpkgs/commit/641d909c4a7538f1539da9240dedb1755c907e40 (from 2025-08-10).

It seems the difference stems from different dates and/or other system properties.
