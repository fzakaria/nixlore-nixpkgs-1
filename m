From: "bdesham" <bdesham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swiftformat: add linux plartform, 0.47.10 -> 0.54.3
Date: Wed, 04 Sep 2024 01:47:55 +0000
Message-ID: <338533.c2327749550@nixpkgs.nixlore.dev>
In-Reply-To: <338533@nixpkgs.nixlore.dev>
References: <338533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338533#issuecomment-2327749550
X-GitHub-Login: bdesham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the Linux binary offered by SwiftFormat is x86-64, but ofborg is trying to run the test on an aarch64 system. I think this derivation needs to be limited to x86 Linux and aarch64 macOS.
