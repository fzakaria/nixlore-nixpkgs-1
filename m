From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] darktable: 4.4.2 -> 4.6.0
Date: Wed, 03 Jan 2024 01:39:17 +0000
Message-ID: <275956.c1874754995@nixpkgs.nixlore.dev>
In-Reply-To: <275956@nixpkgs.nixlore.dev>
References: <275956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275956#issuecomment-1874754995
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
CMake Error at cmake/compiler-versions.cmake:47 (message):
  LLVM Clang C compiler version 13.0.1 is too old and is unsupported.
  Version 14+ is required.
```

Time to get rid of `llvmPackages_13`?
