From: "tsheinen" <tsheinen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cvc5: add python package
Date: Fri, 24 May 2024 11:49:46 +0000
Message-ID: <311171.c2129337667@nixpkgs.nixlore.dev>
In-Reply-To: <311171@nixpkgs.nixlore.dev>
References: <311171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311171#issuecomment-2129337667
X-GitHub-Login: tsheinen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah wait this breaks darwin tests in OfBorg looks like? Maybe?  It's unclear to me why "all checks pass" with an explicit error `error: cycle detected in build of '/nix/store/6ixhxkn3hmyi6y4dz2hwfx3i5vy199ns-cvc5-1.1.2.drv' in the references of output 'lib' from output 'out'` -- but it looks like it did not do this before so i will investigate further
