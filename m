From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] yabai: refactor new sdk pattern; switch to apple-sdk_15; 7.1.4 -> 7.1.5
Date: Mon, 04 Nov 2024 01:52:05 +0000
Message-ID: <352621.c2453696553@nixpkgs.nixlore.dev>
In-Reply-To: <352621@nixpkgs.nixlore.dev>
References: <352621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352621#issuecomment-2453696553
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just learned in https://github.com/NixOS/nixpkgs/pull/353439 that a version of `xcrun` is part of `stdenv`, and tested `xcbuild` is not needed for yabai to build (tested on x86_64-darwin).

> - Darwin includes a platform-specific tool called `xcrun` to help builds locate binaries they need. A version of `xcrun` is part of the `stdenv` on Darwin.
