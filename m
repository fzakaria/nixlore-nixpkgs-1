From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost-build: build correctly with clang (on FreeBSD)
Date: Tue, 04 Jun 2024 18:58:22 +0000
Message-ID: <317214.c2148203235@nixpkgs.nixlore.dev>
In-Reply-To: <317214@nixpkgs.nixlore.dev>
References: <317214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317214#issuecomment-2148203235
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looking at [hydra builds](https://hydra.nixos.org/job/nixpkgs/trunk/boost-build.x86_64-darwin) it seems that darwin defaults to `clang-darwin` for the toolset.

> Running phase: installPhase
warning: No toolsets are configured.
warning: Configuring default toolset "clang-darwin".
