From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elfutils: fix compiling with llvm
Date: Sun, 28 Jul 2024 14:58:07 +0000
Message-ID: <329823.c2254547264@nixpkgs.nixlore.dev>
In-Reply-To: <329823@nixpkgs.nixlore.dev>
References: <329823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329823#issuecomment-2254547264
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

isClang is used for the CFLAGS because it is only an error which occurs in clang. However, the demangler is more of an LLVM specific stdenv issue, theoretically if you were to use the clang but no LLVM stdenv, you would only run into the clang error.
