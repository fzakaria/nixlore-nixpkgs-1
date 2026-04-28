From: "maltuned" <maltuned@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stdenv support for compiling Rust packages and crates with architecture extensions
Date: Tue, 28 Apr 2026 05:54:47 +0000
Message-ID: <412763.c4332699034@nixpkgs.nixlore.dev>
In-Reply-To: <412763@nixpkgs.nixlore.dev>
References: <412763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412763#issuecomment-4332699034
X-GitHub-Login: maltuned
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe it is better to implement this in `rustc-wrapper` like what `cc-wrapper` does? Some packages don't use `buildRustPackage` for building e.g. Linux kernels.
