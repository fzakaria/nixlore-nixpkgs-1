From: "jcaesar" <jcaesar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rust: make pkgsCross.wasi32.rustPlatform.buildRustPackage work
Date: Mon, 08 Jul 2024 23:49:46 +0000
Message-ID: <323161.c2215555858@nixpkgs.nixlore.dev>
In-Reply-To: <323161@nixpkgs.nixlore.dev>
References: <323161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323161#issuecomment-2215555858
X-GitHub-Login: jcaesar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the review.

(The reason I wasn't particularly keen on touching wasilibc is that the following takes ages to build. The floorp failure also happens on master, so that's unrelated.)

---

Result of `nixpkgs-review pr 323161` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package blacklisted:

- nixos-install-tools

  3 packages failed to build:

- floorp
- floorp-unwrapped
- floorp-unwrapped.debug

  32 packages built:

- adoptopenjdk-icedtea-web
- betterbird
- betterbird-unwrapped
- betterbird-unwrapped.debug
- eyewitness
- firefox
- firefox-beta
- firefox-beta-unwrapped
- firefox-beta-unwrapped.debug
- firefox-beta-unwrapped.symbols
- firefox-devedition
- firefox-devedition-unwrapped
- firefox-devedition-unwrapped.debug
- firefox-devedition-unwrapped.symbols
- firefox-esr
- firefox-esr-115-unwrapped
- firefox-esr-115-unwrapped.debug
- firefox-esr-115-unwrapped.symbols
- firefox-mobile
- firefox-unwrapped
- firefox-unwrapped.debug
- firefox-unwrapped.symbols
- firefoxpwa
- librewolf
- librewolf-unwrapped
- librewolf-unwrapped.debug
- sitespeed-io
- slimerjs
- thunderbird
- thunderbird-unwrapped
- thunderbird-unwrapped.debug
- thunderbird-unwrapped.symbols
