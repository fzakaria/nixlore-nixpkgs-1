From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: drop build-time dependency on GHC
Date: Fri, 08 Nov 2024 17:45:17 +0000
Message-ID: <354538.c2465418396@nixpkgs.nixlore.dev>
In-Reply-To: <354538@nixpkgs.nixlore.dev>
References: <354538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354538#issuecomment-2465418396
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Makes total sense. If we ever come around to doing something like #353490, then the separate `.sh` file would be checked that way.

It is probably also feasible to add `passthru.tests` for this. I was considering whether `writeShellApplication` should maybe have a flag (for in nixpkgs use) that moves the `checkPhase` to `passthru.tests`.
