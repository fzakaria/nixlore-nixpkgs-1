From: "danjl1100" <danjl1100@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-audit: 0.20.1 -> 0.21.0
Date: Sat, 02 Nov 2024 21:32:15 +0000
Message-ID: <352474.c2453160341@nixpkgs.nixlore.dev>
In-Reply-To: <352474@nixpkgs.nixlore.dev>
References: <352474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352474#issuecomment-2453160341
X-GitHub-Login: danjl1100
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[The latest commit](https://github.com/itepastra/nixpkgs/commit/6cdaa970796abda50fb7bc07e9f3c2c7cde7b13b) builds the `cargo-audit` package for me on aarch64-darwin.  I'm struggling to figure out, how can I run the cargo-audit.passthru.tests from my checkout?

`nix repl` is showing me `cargo-audit.passthru` is `{ }`, but I may be missing something.
