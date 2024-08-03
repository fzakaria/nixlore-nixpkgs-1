From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] treewide: support structuredAttrs in setup hooks
Date: Sat, 03 Aug 2024 10:59:42 +0000
Message-ID: <318614.c2266675813@nixpkgs.nixlore.dev>
In-Reply-To: <318614@nixpkgs.nixlore.dev>
References: <318614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318614#issuecomment-2266675813
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I will run the tests I did before again, i.e. building selected packages with and without __structuredAttrs, but rebuilding will take a while.

Those tests were successful. For each of meson, ninja, cmake and the autoreconf hook I built a selected package (mentioned in the respective commit message) with and without __structuredAttrs. Both pass on this branch, but the one with __structuredAttrs fails on current master. This proves that this branch does indeed do what it is supposed to do.
