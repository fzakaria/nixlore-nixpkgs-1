From: "MisileLab" <MisileLab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust: build bpfel-unknown-none and bpfeb-unknown-none
Date: Thu, 13 Feb 2025 13:33:32 +0000
Message-ID: <381669.c2656616553@nixpkgs.nixlore.dev>
In-Reply-To: <381669@nixpkgs.nixlore.dev>
References: <381669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381669#issuecomment-2656616553
X-GitHub-Login: MisileLab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This does not build.

rust only supports only [no-std](https://docs.rust-embedded.org/book/intro/no-std.html) build for bpfel and bpfeb, I think that is reason that build failed.
ref: https://doc.rust-lang.org/nightly/rustc/platform-support.html#tier-3
