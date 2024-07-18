From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.vllm: 0.3.3->0.5.2
Date: Thu, 18 Jul 2024 21:29:39 +0000
Message-ID: <328258.c2237650140@nixpkgs.nixlore.dev>
In-Reply-To: <328258@nixpkgs.nixlore.dev>
References: <328258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328258#issuecomment-2237650140
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @CertainLach you mentioned that this need a special triton? It compiles ok for me with the version I fixed in https://github.com/NixOS/nixpkgs/pull/325843.

It was failing at runtime without new triton for me, I still maintain fork of nixpkgs with updated triton because of that.
Not sure if they have fixed this version requirement now, will check it on this PR later
