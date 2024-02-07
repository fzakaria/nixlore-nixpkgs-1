From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] binutils: 2.40 -> 2.41
Date: Wed, 07 Feb 2024 20:45:28 +0000
Message-ID: <283732.c1932839243@nixpkgs.nixlore.dev>
In-Reply-To: <283732@nixpkgs.nixlore.dev>
References: <283732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283732#issuecomment-1932839243
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushed a few changes that should get the branch into testable state:

Backported a `binutils` patch to fix a single `llvm` testsuite failure on `gold-powerpc` test.

Found and fixed at least 3 copies of bundled `ffmpeg` with build failure:
- kodi: backport binutils-2.41 fix for bundled ffmpeg
- mythtv: backport binutils-2.41 fix for bundled ffmpeg
- avidemux: backport binutils-2.41 fix for bundled ffmpeg
