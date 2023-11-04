From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jxrlib: fix build with clang 16
Date: Sat, 04 Nov 2023 21:52:02 +0000
Message-ID: <265493.c1793563527@nixpkgs.nixlore.dev>
In-Reply-To: <265493@nixpkgs.nixlore.dev>
References: <265493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265493#issuecomment-1793563527
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 265493` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- arrayfire

  4 packages failed to build:

- python310Packages.mahotas
- python310Packages.mahotas.dist
- python311Packages.mahotas
- python311Packages.mahotas.dist

  6 packages built:

- cegui
- freeimage
- jxrlib
- ogre (ogre_14)
- ogre_13
- perceptualdiff
