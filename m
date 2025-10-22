From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPython*: bring back buildPython*.override
Date: Wed, 22 Oct 2025 13:22:28 +0000
Message-ID: <366593.r3365764141@nixpkgs.nixlore.dev>
In-Reply-To: <366593@nixpkgs.nixlore.dev>
References: <366593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366593#pullrequestreview-3365764141
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This is useful and will unblock https://github.com/NixOS/nixpkgs/pull/271762 (which itself is blocking fixed-point args in `buildPythonPackage` and `buildPythonApplication`).

I've tested locally in the repl that `buildPythonPackage.override` behaves as expected.

As this is such a trivial patch - and no one has complained in the 10 months it's been open - I plan to merge soon, assuming there is no further feedback. Or I support a self-merge by @ShamrockLee if they prefer.

Reviewed-by: MattSturgeon <MattSturgeon@users.noreply.github.com>
