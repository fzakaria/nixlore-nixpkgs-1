From: "theoparis" <theoparis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pkgsLLVM.llvmPackages_19.compiler-rt
Date: Thu, 25 Jul 2024 06:48:25 +0000
Message-ID: <329838.c2249582225@nixpkgs.nixlore.dev>
In-Reply-To: <329838@nixpkgs.nixlore.dev>
References: <329838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/329838#issuecomment-2249582225
X-GitHub-Login: theoparis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, removing those useLLVM checks resulted in this:
```
compiler-rt> /build/compiler-rt-src-19.0.0-unstable-2024-07-21/compiler-rt/lib/sanitizer_common/sanitizer_errno.cpp:19:10: fatal error: 'errno.h' file not found
compiler-rt>    19 | #include <errno.h>
compiler-rt>       |          ^~~~~~~~~

```
