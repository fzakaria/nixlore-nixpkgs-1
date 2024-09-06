From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.quantities: prevent arbitrary code eval
Date: Fri, 06 Sep 2024 00:17:24 +0000
Message-ID: <339916.c2332942278@nixpkgs.nixlore.dev>
In-Reply-To: <339916@nixpkgs.nixlore.dev>
References: <339916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339916#issuecomment-2332942278
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 339916` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- python311Packages.neo
- python311Packages.neo.dist
- python312Packages.neo
- python312Packages.neo.dist

  8 packages built:

- python311Packages.pylatex
- python311Packages.pylatex.dist
- python311Packages.quantities
- python311Packages.quantities.dist
- python312Packages.pylatex
- python312Packages.pylatex.dist
- python312Packages.quantities
- python312Packages.quantities.dist
