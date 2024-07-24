From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] emscripten: 3.1.55 -> 3.1.64
Date: Wed, 24 Jul 2024 20:28:13 +0000
Message-ID: <326633.c2248842999@nixpkgs.nixlore.dev>
In-Reply-To: <326633@nixpkgs.nixlore.dev>
References: <326633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326633#issuecomment-2248842999
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Additionally -- looks like for llvm git, linux has just been stuck in "queued" (https://hydra.nixos.org/job/nixpkgs/trunk/tests.cc-wrapper.llvmTests.llvmPackages_git.clang.x86_64-linux) and darwin has been failing repeatedly, which is why they aren't in the cache (https://hydra.nixos.org/job/nixpkgs/trunk/tests.cc-wrapper.llvmTests.llvmPackages_git.clang.aarch64-darwin). It only seems to go back two hydra cycles, so not sure if it got kicked off by https://github.com/NixOS/nixpkgs/pull/329570.
