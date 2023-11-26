From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libedit: manually define __STDC_ISO_10646__ to fix the build issue against musl
Date: Sun, 26 Nov 2023 16:28:44 +0000
Message-ID: <270143.c1826828441@nixpkgs.nixlore.dev>
In-Reply-To: <270143@nixpkgs.nixlore.dev>
References: <270143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270143#issuecomment-1826828441
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`clang`'s effort to add it there: https://reviews.llvm.org/D137043
