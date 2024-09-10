From: "phip1611" <phip1611@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: limine
Date: Tue, 10 Sep 2024 12:18:18 +0000
Message-ID: <304746.c2340544903@nixpkgs.nixlore.dev>
In-Reply-To: <304746@nixpkgs.nixlore.dev>
References: <304746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304746#issuecomment-2340544903
X-GitHub-Login: phip1611
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed that the build fails because `build-aux/freestanding-toolchain` fails the step `validate_cc(aarch64, c) -> validate_lang()`.

Can it bee that `clang` changed recently (past 6 months) in nixpkgs and, unlike on Ubuntu, doesn't come with proper cross-compilation support anymore?
