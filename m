From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openmpi: 5.0.6 -> 5.0.7
Date: Tue, 06 May 2025 07:50:52 +0000
Message-ID: <402993.c2853594228@nixpkgs.nixlore.dev>
In-Reply-To: <402993@nixpkgs.nixlore.dev>
References: <402993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402993#issuecomment-2853594228
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @doronbehar Since the "spawn" issue is a won't-fix with `mpi4py`, we should maybe disable these tests in `mpi4py`?

As I wrote in the upstream issue, I disabled more and more tests that hanged and didn't manage to conclude which tests exactly cause the issue. I'm afraid that so many tests failing / hanging is a sign of true incompatibility with openmpi 5.0.7 that users of mpi4py might observe too, so I'm hesitant to do so. It'd be interesting to test this against `openmpi` from branch `main` like they said, and maybe prove them that this is not an openmpi issue..
