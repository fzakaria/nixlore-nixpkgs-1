From: "mattpolzin" <mattpolzin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] raylib: fix darwin builds
Date: Wed, 28 Aug 2024 02:34:16 +0000
Message-ID: <337681.c2313977127@nixpkgs.nixlore.dev>
In-Reply-To: <337681@nixpkgs.nixlore.dev>
References: <337681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337681#issuecomment-2313977127
X-GitHub-Login: mattpolzin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 337681` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- eepers

  4 packages failed to build:

- python311Packages.raylib-python-cffi
- python311Packages.raylib-python-cffi.dist
- python312Packages.raylib-python-cffi
- python312Packages.raylib-python-cffi.dist

  2 packages built:

- raylib
- raylib-games

These results are fine; `raylib` built, which is more than can be said for `master`. That just uncovered a few dependent packages' build failures.
