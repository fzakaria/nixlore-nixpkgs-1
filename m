From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tracexec: Packaging improvements
Date: Sat, 18 May 2024 15:36:16 +0000
Message-ID: <310158.c2118860127@nixpkgs.nixlore.dev>
In-Reply-To: <310158@nixpkgs.nixlore.dev>
References: <310158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310158#issuecomment-2118860127
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I defined it here: https://github.com/kxxt/tracexec/blob/main/.cargo/config.toml . It's because rust defaults to linking with `cc` and that will fail with a recent gcc(e.g. gcc13/14) when cross-compiling from x86_64 host to aarch64 target.

@kxxt What would be a good solution to that?

As in, can that be written such that it does not break native (non-cross) compilation, or should we work around that in nixpkgs somehow?

(The cross-compilation of the package currently works in nixpkgs btw, I just tested it and edited put the invocation into https://github.com/NixOS/nixpkgs/pull/310158#issuecomment-2118844349, in case that is useful for you).
