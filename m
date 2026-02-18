From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsCross.ucrtAarch64.zlib
Date: Wed, 18 Feb 2026 22:29:13 +0000
Message-ID: <366427.c3923546350@nixpkgs.nixlore.dev>
In-Reply-To: <366427@nixpkgs.nixlore.dev>
References: <366427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366427#issuecomment-3923546350
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it is absent from any sort of standard include path for the CLang compiler.

The `winver.h` error also shows up when building `windows.pthreads`, both on `pkgsCross.mingw-ucrt-aarch64` and `pkgsCross.mingw-ucrt-x86_64-llvm` :
```
       > src/version.rc:23:10: fatal error: 'winver.h' file not found
       >    23 | #include <winver.h>
```
