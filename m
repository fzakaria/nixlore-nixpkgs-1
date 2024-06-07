From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsLLVM.kexec-tools
Date: Fri, 07 Jun 2024 06:56:52 +0000
Message-ID: <317526.c2154211679@nixpkgs.nixlore.dev>
In-Reply-To: <317526@nixpkgs.nixlore.dev>
References: <317526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/317526#issuecomment-2154211679
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > i can build fine using `clangStdenv` which uses gnu binutils ld i believe.
> 
> Doesn't work for me. I still get the same error during the build phase.

```
nix-build --expr 'with import ./. {}; kexec-tools.override { stdenv = clangStdenv; }'
```
?
