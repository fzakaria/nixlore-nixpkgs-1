From: "frogamic" <frogamic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.pylink-square: 1.2.0 -> 1.2.1
Date: Mon, 15 Jul 2024 04:56:04 +0000
Message-ID: <326627.r2176854938@nixpkgs.nixlore.dev>
In-Reply-To: <326627@nixpkgs.nixlore.dev>
References: <326627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326627#pullrequestreview-2176854938
X-GitHub-Login: frogamic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 326627` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  14 packages failed to build:

- nitrokey-app2
- nitrokey-app2.dist
- pynitrokey (python312Packages.pynitrokey)
- pynitrokey.dist (python312Packages.pynitrokey.dist)
- pyocd (python312Packages.pyocd)
- pyocd.dist (python312Packages.pyocd.dist)
- python311Packages.pynitrokey
- python311Packages.pynitrokey.dist
- python311Packages.spsdk
- python311Packages.spsdk.dist
- python312Packages.pyocd-pemicro
- python312Packages.pyocd-pemicro.dist
- python312Packages.spsdk
- python312Packages.spsdk.dist

  8 packages built:

- python311Packages.pylink-square
- python311Packages.pylink-square.dist
- python311Packages.pyocd
- python311Packages.pyocd-pemicro
- python311Packages.pyocd-pemicro.dist
- python311Packages.pyocd.dist
- python312Packages.pylink-square
- python312Packages.pylink-square.dist

Broken packages are due to unrelated issues.

Reviewed-by: frogamic <frogamic@users.noreply.github.com>
