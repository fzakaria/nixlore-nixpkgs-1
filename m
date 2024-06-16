From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rustc on LLVM stdenv
Date: Sun, 16 Jun 2024 14:52:39 +0000
Message-ID: <311930.c2171697549@nixpkgs.nixlore.dev>
In-Reply-To: <311930@nixpkgs.nixlore.dev>
References: <311930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/311930#issuecomment-2171697549
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just curious, what's the difference between `libgcc` and `libgcc_s`? `liburing` has this same issue but with `libgcc`, I'm wondering if the solution applied upstream for #320177 could be applied here (upstream PR: https://github.com/axboe/liburing/pull/1016).
