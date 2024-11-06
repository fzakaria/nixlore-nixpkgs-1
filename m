From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby: add missing recommended `gmp` dependency
Date: Wed, 06 Nov 2024 08:26:09 +0000
Message-ID: <352079.c2458983431@nixpkgs.nixlore.dev>
In-Reply-To: <352079@nixpkgs.nixlore.dev>
References: <352079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352079#issuecomment-2458983431
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can try benchmark it myself,

in nixpkgs there are a lot of things to consider, I think gmp is used by gcc, not sure what clang uses( probably llvm) . It's good to match upstream we just need to do more checks as nixpkgs supports a lot of permutations, eg gcc/clang/muslc/static/cros
