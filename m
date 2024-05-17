From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tracexec: Packaging improvements
Date: Fri, 17 May 2024 19:01:24 +0000
Message-ID: <310158.c2118214632@nixpkgs.nixlore.dev>
In-Reply-To: <310158@nixpkgs.nixlore.dev>
References: <310158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310158#issuecomment-2118214632
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `seccomp-bpf` feature isn't available for riscv64 architecture due to seccompiler doesn't support it: [rust-vmm/seccompiler#72](https://github.com/rust-vmm/seccompiler/pull/72) .

Done.

> And a kind reminder that in the future tests should be run single threaded, with `RUST_TEST_THREADS=1`

I'm skipping over this as https://github.com/kxxt/tracexec/releases/tag/v0.2.2 mentions this as fixed.
