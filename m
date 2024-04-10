From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openblas: 0.3.26 -> 0.3.27
Date: Wed, 10 Apr 2024 19:56:00 +0000
Message-ID: <301733.c2048331691@nixpkgs.nixlore.dev>
In-Reply-To: <301733@nixpkgs.nixlore.dev>
References: <301733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301733#issuecomment-2048331691
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream has since committed https://github.com/OpenMathLib/OpenBLAS/commit/48e017de095018c60d83355804a3075658b4970c, which does fix the build, but I wonder whether it might be papering over an underlying issue, since it's usually fine to run tests for same-architecture static builds.
