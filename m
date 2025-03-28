From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luaPackages.luv: 1.48.0-2 -> 1.50.0-1
Date: Fri, 28 Mar 2025 15:06:45 +0000
Message-ID: <393966.c2761641307@nixpkgs.nixlore.dev>
In-Reply-To: <393966@nixpkgs.nixlore.dev>
References: <393966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393966#issuecomment-2761641307
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

could we interest you in running the tests as well ? the Makefile has a "test" target that calls lua scripts that I assume dont have many dependencies (but maybe some submodules).
