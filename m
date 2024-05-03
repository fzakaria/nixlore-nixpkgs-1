From: "JayRovacsek" <JayRovacsek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.xcffib: Fix darwin build
Date: Fri, 03 May 2024 00:53:10 +0000
Message-ID: <308602.c2091967506@nixpkgs.nixlore.dev>
In-Reply-To: <308602@nixpkgs.nixlore.dev>
References: <308602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308602#issuecomment-2091967506
X-GitHub-Login: JayRovacsek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 308602` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- python311Packages.qtile-extras
- python311Packages.qtile-extras.dist

  6 packages failed to build:

- python312Packages.sphinxcontrib-wavedrom
- python312Packages.sphinxcontrib-wavedrom.dist
- python312Packages.xcffib
- python312Packages.xcffib.dist
- python312Packages.xpybutil
- python312Packages.xpybutil.dist

  6 packages built:

- python311Packages.sphinxcontrib-wavedrom
- python311Packages.sphinxcontrib-wavedrom.dist
- python311Packages.xcffib
- python311Packages.xcffib.dist
- python311Packages.xpybutil
- python311Packages.xpybutil.dist
