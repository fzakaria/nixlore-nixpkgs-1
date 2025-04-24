From: "andre4ik3" <andre4ik3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] age-plugin-se: build on linux
Date: Thu, 24 Apr 2025 00:26:59 +0000
Message-ID: <401265.c2825840807@nixpkgs.nixlore.dev>
In-Reply-To: <401265@nixpkgs.nixlore.dev>
References: <401265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401265#issuecomment-2825840807
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I was thinking to maybe do it [with swiftpm2nix](https://github.com/andre4ik3/nixpkgs/commit/6f032536a623bc3b63b3b1e3caf5c82370c0b975), but if this also works then it's cool.

I was able to build it on `x86_64-linux` and it works great, however I wasn't able to test it on `aarch64-linux` due to a seemingly unrelated XCTest build failure. Either way it works fine and works on Darwin as well (tested on `aarch64-darwin`).
