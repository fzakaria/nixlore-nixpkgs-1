From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python311Packages.{osqp,cvxpy,jaxopt,qutip}: scipy 1.12 fixes
Date: Sun, 04 Feb 2024 19:29:55 +0000
Message-ID: <286237.c1925890308@nixpkgs.nixlore.dev>
In-Reply-To: <286237@nixpkgs.nixlore.dev>
References: <286237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286237#issuecomment-1925890308
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aarch64-linux is [failing](https://logs.ofborg.org/?key=nixos/nixpkgs.286237&attempt_id=eea38019-5bf3-4dfb-96b0-133d0d737e2a)  opened issues:
- https://github.com/google/jaxopt/issues/577
- https://github.com/qutip/qutip/issues/2316

x64-linux [times-out](https://logs.ofborg.org/?key=nixos/nixpkgs.286237&attempt_id=2e37d0a2-81fb-4e9d-b069-eb2d3495d5dc) but passes when run locally
