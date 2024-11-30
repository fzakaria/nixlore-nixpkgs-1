From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: tui-logger
Date: Sat, 30 Nov 2024 09:44:31 +0000
Message-ID: <359665.c2508903913@nixpkgs.nixlore.dev>
In-Reply-To: <359665@nixpkgs.nixlore.dev>
References: <359665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359665#issuecomment-2508903913
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To add on top of that, there is no `src/main.rs` nor any `[[bin]]` entries in the Cargo.toml. There are example executables, but this is fundamentally just a library and you can use those just fine with Cargo natively without Nix.
