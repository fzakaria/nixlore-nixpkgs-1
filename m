From: "pca006132" <pca006132@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] llvmPackages.bolt: init at 17.0.6
Date: Sun, 31 Mar 2024 17:47:41 +0000
Message-ID: <289587.c2028842156@nixpkgs.nixlore.dev>
In-Reply-To: <289587@nixpkgs.nixlore.dev>
References: <289587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289587#issuecomment-2028842156
X-GitHub-Login: pca006132
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK just added llvm 18, submitted a PR to upstream, tidied up the patch, as well as enabled RISCV support. The tablegen stuff is different for every LLVM version, so it is a bit annoying to keep them. Will see if upstream has a better way of doing this, maybe factor the cmake code.
