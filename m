From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: cargo-aoc
Date: Sat, 07 Dec 2024 18:24:17 +0000
Message-ID: <362526.c2525269165@nixpkgs.nixlore.dev>
In-Reply-To: <362526@nixpkgs.nixlore.dev>
References: <362526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/362526#issuecomment-2525269165
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No problem! For starters you could verify that the package name, version, source (~~github repo~~ crates.io package), and metadata (description, homepage, license, ...) all match what you would expect. Then you could check that the package actually builds and works as intended, e.g. using `nix shell github:nixos/nixpkgs/pull/362859/merge#cargo-aoc` and then `cargo aoc ...`
