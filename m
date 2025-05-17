From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xalanc: fix Clang 19 and GCC 15 compat
Date: Sat, 17 May 2025 13:09:04 +0000
Message-ID: <407880.c2888384104@nixpkgs.nixlore.dev>
In-Reply-To: <407880@nixpkgs.nixlore.dev>
References: <407880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407880#issuecomment-2888384104
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gentoo and MinGW have chosen the same approach to address this build failure:

- https://github.com/msys2/MINGW-packages/blob/a0a69fb3ad472631b5ef9c840a3b32bd6ae1bceb/mingw-w64-xalan-c/06-fix-build-with-clang-19.patch
- https://github.com/gentoo/gentoo/blob/62032710b0a51f0bde4ccbe4771f144aa00fab7a/dev-libs/xalan-c/files/xalan-c-1.12-gcc-15.patch
