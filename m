From: "CobaltCause" <CobaltCause@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: cargo-llvm-cov in aarch64-darwin
Date: Sun, 27 Oct 2024 16:28:32 +0000
Message-ID: <351574.c2440088240@nixpkgs.nixlore.dev>
In-Reply-To: <351574@nixpkgs.nixlore.dev>
References: <351574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351574#issuecomment-2440088240
X-GitHub-Login: CobaltCause
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is expected: https://github.com/NixOS/nixpkgs/blob/18536bf04cd71abd345f9579158841376fdd0c5a/pkgs/development/tools/rust/cargo-llvm-cov/default.nix#L96-L97
