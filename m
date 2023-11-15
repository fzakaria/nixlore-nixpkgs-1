From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openai-triton-llvm: fix aarch64 and cross-compilation
Date: Wed, 15 Nov 2023 02:51:51 +0000
Message-ID: <267209.c1811727892@nixpkgs.nixlore.dev>
In-Reply-To: <267209@nixpkgs.nixlore.dev>
References: <267209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267209#issuecomment-1811727892
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good thing I caught that, I guess tests only passed because they're not in ``installCheck``.
If it stayed, most likely ``llvm-config`` would have had bad paths.
(All this limited to cross-compiling, native ``aarch64`` would have been fine.)
