From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Package.mpi4py: align with upstream checkPhase
Date: Mon, 14 Apr 2025 11:56:26 +0000
Message-ID: <398388.c2801466304@nixpkgs.nixlore.dev>
In-Reply-To: <398388@nixpkgs.nixlore.dev>
References: <398388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398388#issuecomment-2801466304
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, running pytest with pytestCheckHook does not start with mpiexec, you will still see these errors.

As an example, this sentence is phrased horribly.. In general, although you seem competent, cooperating with you is very hard :( due to such confusing sentences.

> This prove pytestCheckHook is not fully compatible with unittest examples.

I think I understand this part of your claims. Did you try using `unittestCheckHook`?

> avoide these errors. (Since these error does fail the test, setting mpiexec before pytest is not realy needed)

I'm sorry but I don't understand why.
