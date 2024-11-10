From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/73] llvmPackages: llvmPackages_{16,18} -> llvmPackages_19
Date: Sun, 10 Nov 2024 02:36:59 +0000
Message-ID: <354107.c2466555093@nixpkgs.nixlore.dev>
In-Reply-To: <354107@nixpkgs.nixlore.dev>
References: <354107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354107#issuecomment-2466555093
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It turns out that LLVM 19 defines `TARGET_OS_*` macros itself, presumably like the Xcode toolchain has already been doing, so we can get rid of a bunch of hacks across the tree once this is merged 🎉
