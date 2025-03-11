From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Remove -nostdlibinc flag from clang when building for android-prebuilt
Date: Tue, 11 Mar 2025 17:42:57 +0000
Message-ID: <389028.c2715196785@nixpkgs.nixlore.dev>
In-Reply-To: <389028@nixpkgs.nixlore.dev>
References: <389028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389028#issuecomment-2715196785
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is this the prebuilt Android toolchain? It presumably regressed because it was previously in an LLVM patch, which don’t get applied to prebuilt toolchains.
