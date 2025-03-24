From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_llvmPackages=5Fgit:_21.0.0-unstable-2025-03-16_?= =?utf-8?q?->_21.0.0-unstable-2025-=E2=80=A6?=
Date: Mon, 24 Mar 2025 09:34:10 +0000
Message-ID: <392629.c2747466627@nixpkgs.nixlore.dev>
In-Reply-To: <392629@nixpkgs.nixlore.dev>
References: <392629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392629#issuecomment-2747466627
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Weekly LLVM git bump, we have to add the `libc` directory into the `llvm.src` due to `llvm-gpu-loader` requiring it.

Would be good to note this sort of thing in the commit message as well as just the PR body, which doesn't make it into the git history.
