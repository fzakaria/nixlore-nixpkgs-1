From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] fontbakery: fix build failures
Date: Sun, 31 Mar 2024 03:28:24 +0000
Message-ID: <300400.c2028541183@nixpkgs.nixlore.dev>
In-Reply-To: <300400@nixpkgs.nixlore.dev>
References: <300400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300400#issuecomment-2028541183
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 300400` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- python312Packages.fontbakery
- python312Packages.fontbakery.dist
- python312Packages.glyphsets
- python312Packages.glyphsets.dist

  16 packages built:

- fontbakery (python311Packages.fontbakery)
- fontbakery.dist (python311Packages.fontbakery.dist)
- python311Packages.gflanguages
- python311Packages.gflanguages.dist
- python311Packages.gfsubsets
- python311Packages.gfsubsets.dist
- python311Packages.glyphsets
- python311Packages.glyphsets.dist
- shaperglot (python311Packages.shaperglot)
- shaperglot.dist (python311Packages.shaperglot.dist)
- python312Packages.gflanguages
- python312Packages.gflanguages.dist
- python312Packages.gfsubsets
- python312Packages.gfsubsets.dist
- python312Packages.shaperglot
- python312Packages.shaperglot.dist
