From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsLLVM.kexec-tools
Date: Fri, 07 Jun 2024 06:47:47 +0000
Message-ID: <317526.c2154200495@nixpkgs.nixlore.dev>
In-Reply-To: <317526@nixpkgs.nixlore.dev>
References: <317526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317526#issuecomment-2154200495
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have discovered that adding `-static` makes the command work.

i guess the clang linker is not happy. i can build fine using `clangStdenv` which uses gnu binutils ld i believe.
