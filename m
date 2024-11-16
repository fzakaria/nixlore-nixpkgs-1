From: "tarc" <tarc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghostscript: fix installCheck on aarch64-darwin
Date: Sat, 16 Nov 2024 03:53:04 +0000
Message-ID: <355853.c2480378191@nixpkgs.nixlore.dev>
In-Reply-To: <355853@nixpkgs.nixlore.dev>
References: <355853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355853#issuecomment-2480378191
X-GitHub-Login: tarc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 355853` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python311Packages.matplotlib
- python311Packages.matplotlib.dist (python311Packages.matplotlib.dist.dist)

  3 packages built:

- ghostscript
- ghostscript.doc (ghostscript.doc.doc ,ghostscript.doc.man)
- ghostscript.man (ghostscript.man.doc ,ghostscript.man.man)
