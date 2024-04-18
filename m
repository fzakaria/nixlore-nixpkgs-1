From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.{matchpy,uarray}: unbreak
Date: Thu, 18 Apr 2024 20:33:15 +0000
Message-ID: <305016.r2009833836@nixpkgs.nixlore.dev>
In-Reply-To: <305016@nixpkgs.nixlore.dev>
References: <305016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305016#pullrequestreview-2009833836
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 305016` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- python311Packages.loopy
- python311Packages.loopy.dist
- python312Packages.loopy
- python312Packages.loopy.dist

  12 packages built:

- python311Packages.matchpy
- python311Packages.matchpy.dist
- python311Packages.pymbolic
- python311Packages.pymbolic.dist
- python311Packages.uarray
- python311Packages.uarray.dist
- python312Packages.matchpy
- python312Packages.matchpy.dist
- python312Packages.pymbolic
- python312Packages.pymbolic.dist
- python312Packages.uarray
- python312Packages.uarray.dist

Reviewed-by: kirillrdy <kirillrdy@users.noreply.github.com>
