From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Package.mpi4py: align with upstream checkPhase
Date: Mon, 14 Apr 2025 11:28:49 +0000
Message-ID: <398388.c2801400107@nixpkgs.nixlore.dev>
In-Reply-To: <398388@nixpkgs.nixlore.dev>
References: <398388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398388#issuecomment-2801400107
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I partially understand what you are saying, but I don't understand how your suggestion is better. TBH, I don't understand how this comment helps:

https://github.com/NixOS/nixpkgs/blob/31180a926e448a45fc371f1f37e5fbaefb4bbe12/pkgs/by-name/mp/mpiCheckPhaseHook/mpi-check-hook.sh#L51-L55

> you can run single `pytest test/test_util_pool.py` either by setting pytestFlagsArray or develop in `nix develop` and compare with simply run "python test/test_util_pool.py". The same for demo/futures/test_futures.py.

I'm not sure I understand what do you suggest here exactly - what will happen if I'll do that? What would it prove? I anticipate that it will fail just like it failed in the context of the full test suite.

> 2\. pytestCheckHook is not fully compatible with unittest examples, it will throw a module not found error if the tests_*.py import itself.

Then why don't we experience this issue with openmpi?

> I encounter this error in petsc4py and slepc4py.

And with which mpi implementation?
