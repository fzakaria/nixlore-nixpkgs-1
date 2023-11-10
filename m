From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] texlive.dvisvgm.pkgs: fix build with clang 16
Date: Fri, 10 Nov 2023 03:37:10 +0000
Message-ID: <266569.c1805024516@nixpkgs.nixlore.dev>
In-Reply-To: <266569@nixpkgs.nixlore.dev>
References: <266569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266569#issuecomment-1805024516
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 266569` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  7 packages marked as broken and skipped:

- manim
- manim.dist
- xyce
- xyce-parallel
- xyce-parallel.doc
- xyce.doc
- yosys-bluespec

  2 packages failed to build:

- blahtexml
- blahtexml.doc

  9 packages built:

- advi
- ne
- nuweb
- texliveFull
- texliveFull.info
- texliveFull.man
- texliveMedium
- texliveMedium.info
- texliveMedium.man
