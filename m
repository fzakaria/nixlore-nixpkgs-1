From: "aykevl" <aykevl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: tinygo
Date: Wed, 07 Feb 2024 10:33:47 +0000
Message-ID: <286566.c1931752003@nixpkgs.nixlore.dev>
In-Reply-To: <286566@nixpkgs.nixlore.dev>
References: <286566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/286566#issuecomment-1931752003
X-GitHub-Login: aykevl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The next TinyGo release should fix a lot of these issues because now we're actually testing Nix support in CI (through flakes, but still). Take a look at this PR for example which I'll make ready once the coming release happens:
https://github.com/NixOS/nixpkgs/pull/262346

These are the PRs that added Nix support to TinyGo, they might be worth backporting if you don't want to wait until the next release:
https://github.com/tinygo-org/tinygo/pull/3948
https://github.com/tinygo-org/tinygo/pull/3952
