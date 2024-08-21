From: "nightkr" <nightkr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vector: fix compatibility with Rust 1.80
Date: Wed, 21 Aug 2024 10:54:02 +0000
Message-ID: <336302.c2301762149@nixpkgs.nixlore.dev>
In-Reply-To: <336302@nixpkgs.nixlore.dev>
References: <336302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336302#issuecomment-2301762149
X-GitHub-Login: nightkr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All NixOS tests pass except for `syslog-quickwit`, which fails to compile quickwit because it is still using an old `time` (https://github.com/NixOS/nixpkgs/issues/332957).
