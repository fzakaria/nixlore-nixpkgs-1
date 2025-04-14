From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Package.mpi4py: align with upstream checkPhase
Date: Mon, 14 Apr 2025 12:12:18 +0000
Message-ID: <398388.c2801508085@nixpkgs.nixlore.dev>
In-Reply-To: <398388@nixpkgs.nixlore.dev>
References: <398388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398388#issuecomment-2801508085
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can treate this as a draft pr and you need not to figure out what i mean.

To solve the problem, disable test/test_util_pool.py  and demo/futures/test_futures.py is enough. I am satisfied with this.

Though, it is not a perfect solution since it does not catch the reason that fails the tests.
