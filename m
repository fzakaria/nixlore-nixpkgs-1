From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luaPackages.luv: 1.48.0-2 -> 1.50.0-1
Date: Fri, 28 Mar 2025 23:13:22 +0000
Message-ID: <393966.c2762811571@nixpkgs.nixlore.dev>
In-Reply-To: <393966@nixpkgs.nixlore.dev>
References: <393966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393966#issuecomment-2762811571
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not a problem if we dont run 100% of the tests. In the sandbox it's hard anyway but it's helpful to detect some big breakage so feel free to remove the tests that dont pass, ideally with a comment. If we build from a git checkout rather than tarball it's fine.

If it compiles against a vendored library that should be fixed to use nixpkgs' libuv, there is no reason here I think of using a vendored lib. Thanks for trying <3
