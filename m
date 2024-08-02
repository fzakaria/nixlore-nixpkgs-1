From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valgrind: fix building with llvm
Date: Fri, 02 Aug 2024 21:05:08 +0000
Message-ID: <329995.c2266144083@nixpkgs.nixlore.dev>
In-Reply-To: <329995@nixpkgs.nixlore.dev>
References: <329995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329995#issuecomment-2266144083
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> do you think we could instead add a `withSantizers ? haveLibc` configuration flag to compiler-rt? I think that would be cleaner.

Yeah, having the ability to turn off sanitizers or having a `llvmPackages.compiler-rt-no-libc-no-sanitizers` drv might help here.
