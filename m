From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.scs: relax floating point precision for linux test
Date: Sat, 27 Jan 2024 17:29:37 +0000
Message-ID: <284299.c1913268317@nixpkgs.nixlore.dev>
In-Reply-To: <284299@nixpkgs.nixlore.dev>
References: <284299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284299#issuecomment-1913268317
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 284299` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  12 packages failed to build:

- python311Packages.bambi
- python311Packages.bambi.dist
- python311Packages.blackjax
- python311Packages.blackjax.dist
- python311Packages.cvxpy
- python311Packages.cvxpy.dist
- python311Packages.jaxopt
- python311Packages.jaxopt.dist
- python311Packages.qpsolvers
- python311Packages.qpsolvers.dist
- python311Packages.qutip
- python311Packages.qutip.dist

  2 packages built:

- python311Packages.scs
- python311Packages.scs.dist
