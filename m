From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rust 1.80.0 breaks some packages
Date: Tue, 20 Aug 2024 09:15:33 +0000
Message-ID: <332957.c2298375579@nixpkgs.nixlore.dev>
In-Reply-To: <332957@nixpkgs.nixlore.dev>
References: <332957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332957#issuecomment-2298375579
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jjpe responding here to https://github.com/rust-lang/rust/issues/127343#issuecomment-2295313993, because it would be OT in the Rust thread.

We do not need upstream maintenance to fix this regression.  It can be fixed with a trivial downstream patch, and that's already happened in lots of cases.  An upstream fix is of course preferable, but we don't need to have any one of these packages broken indefinitely.
