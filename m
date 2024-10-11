From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Impossible to use clang to build rust packages
Date: Fri, 11 Oct 2024 02:25:47 +0000
Message-ID: <303796.c2406415121@nixpkgs.nixlore.dev>
In-Reply-To: <303796@nixpkgs.nixlore.dev>
References: <303796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/303796#issuecomment-2406415121
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, these are two of the best (probably only) options. I suggest `pkgsLLVM` since it gives you an environment that is purely LLVM on target. Overriding a single package to use LLVM will result in an LLVM + GCC environment. If you have any issues with `clangStdenv` when doing this, I suggest giving `pkgsLLVM` a shot.
