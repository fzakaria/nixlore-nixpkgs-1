From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] casadi: build on darwin
Date: Mon, 12 Aug 2024 20:42:01 +0000
Message-ID: <333314.c2284870701@nixpkgs.nixlore.dev>
In-Reply-To: <333314@nixpkgs.nixlore.dev>
References: <333314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333314#issuecomment-2284870701
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does `casadi` have `meta.platforms` set?

no. But I can find `165/165 Test #165: example-py-casadi-quadrotor-ocp ....................   Passed    7.15 sec` in `nix log .#python3Packages.pinocchio` on aarch64-darwin, so I think this is fine.
