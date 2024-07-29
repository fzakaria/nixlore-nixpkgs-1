From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x265: fix compiling with clang
Date: Mon, 29 Jul 2024 21:36:40 +0000
Message-ID: <330252.r2206142957@nixpkgs.nixlore.dev>
In-Reply-To: <330252@nixpkgs.nixlore.dev>
References: <330252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330252#pullrequestreview-2206142957
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

```
x265> [ 98%] Built target encoder     
x265> [ 98%] Built target common     
x265> make[2]: *** No rule to make target 'common/CMakeFiles/common.dir/x86/pixel-a.asm.o', needed by 'libx265.a'.  Stop.     
x265> make[1]: *** [CMakeFiles/Makefile2:121: CMakeFiles/x265-static.dir/all] Error 2                                                                                       
x265> make: *** [Makefile:136: all] Error 2     
x265> make: Leaving directory '/build/x265_3.5/source/build-10bits'     
x265> /nix/store/k0x759gbjakj7zkg2cb0g88ksl68713x-stdenv-linux/setup: line 193: pop_var_context: head of shell_variables not a function context     
```
