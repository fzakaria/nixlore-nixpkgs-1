From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/stub-ld: init module
Date: Wed, 29 Nov 2023 09:55:56 +0000
Message-ID: <269551.c1831570289@nixpkgs.nixlore.dev>
In-Reply-To: <269551@nixpkgs.nixlore.dev>
References: <269551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269551#issuecomment-1831570289
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently writing a nixos test for this, and in addition to checking that the links are added and removed correctly, I also want the test to actually run an FHS binary and check that the message is printed to stderr. I'm not sure what FHS binary I should use in the test, though.

I want something small, simple, dynamically linked, and available via a highly stable permalink for x86_64, i686, and aarch64 architectures. I have been using [releases of rustic](https://github.com/rustic-rs/rustic/releases/tag/v0.6.1) for local testing, but if I'm going to hardcode them into a nixos test, I'd like to look harder for something better.

Anyone have a suggestion? Is there a compiled version of gnu hello out there at a stable download location? Is there a way to produce an FHS binary with nixpkgs I don't know about?

Another option might be to use the `src` of a binary package already in nixpkgs to get one.
