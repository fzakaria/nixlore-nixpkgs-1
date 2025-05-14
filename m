From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci/eval/release-checks: init
Date: Wed, 14 May 2025 21:03:06 +0000
Message-ID: <406825.c2881571967@nixpkgs.nixlore.dev>
In-Reply-To: <406825@nixpkgs.nixlore.dev>
References: <406825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406825#issuecomment-2881571967
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As of the last commit:
- [Eval](https://github.com/winterqt/nixpkgs/actions/runs/15030866013) took 5m30s
- [Release checks](https://github.com/winterqt/nixpkgs/actions/runs/15030866009) took 6m50s (a good portion of that time spent waiting for eval to finish)

I think we're in a pretty good spot now that both evals run in parallel.
