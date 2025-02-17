From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: strip-nondeterminism: doesn't work without setting the type
Date: Mon, 17 Feb 2025 16:26:15 +0000
Message-ID: <382824.c2663585716@nixpkgs.nixlore.dev>
In-Reply-To: <382824@nixpkgs.nixlore.dev>
References: <382824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/382824#issuecomment-2663585716
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works here on master

```sh
$ PATH= ./result/bin/strip-nondeterminism -v deadnix-main.zip
strip-nondeterminism: Not using a canonical time
strip-nondeterminism: Using normalizers: bflt cpio gettext gzip jar javadoc javaproperties jmod png pyzip uimage zip
Normalizing deadnix-main.zip
````


Here's a update anyways https://github.com/NixOS/nixpkgs/pull/382870
