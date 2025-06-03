From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv support for compiling Rust packages and crates with architecture extensions
Date: Tue, 03 Jun 2025 14:48:41 +0000
Message-ID: <412763.c2935710748@nixpkgs.nixlore.dev>
In-Reply-To: <412763@nixpkgs.nixlore.dev>
References: <412763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412763#issuecomment-2935710748
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah but then we are already in the situation that we can set different things with gcc.arch than with rust.arch (IMHO the gcc version is misleading here, as it's not just the pure arch). But that is exactly what I tried so say what IMHO should be avoided.


IMHO splitting out optimizations out of the gcc.arch is more understandable on the long run.
