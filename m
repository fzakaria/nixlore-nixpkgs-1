From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.llvm.clang: remove -nostdlibinc flag
Date: Thu, 02 Jan 2025 14:57:07 +0000
Message-ID: <370180.c2567901072@nixpkgs.nixlore.dev>
In-Reply-To: <370180@nixpkgs.nixlore.dev>
References: <370180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370180#issuecomment-2567901072
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I confirm that this definitely seems messed up but sadly don’t understand ROCm enough to know what the correct solution is.

By “built with `libstdc++`” – do you mean the LLVM tooling itself, or does even GPU‐targeting code use `libstdc++`? I’d be surprised by the latter; if it has C++ support at all I’d expect it to be `libc++`.
