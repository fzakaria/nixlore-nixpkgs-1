From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] openbsd: many new small packages
Date: Thu, 16 Jan 2025 02:50:08 +0000
Message-ID: <371699.c2594361949@nixpkgs.nixlore.dev>
In-Reply-To: <371699@nixpkgs.nixlore.dev>
References: <371699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371699#issuecomment-2594361949
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There was a commit missing that added openbsd.mount.

You can't build `pkgsCross.x86_64-openbsd.unixtools` as it's a package set that not everything is implemented for. Everything named in the diff should work, with the caveat that `unixtools.watch` will require https://github.com/NixOS/nixpkgs/pull/358066 (requires mass rebuild) to be merged first.
