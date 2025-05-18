From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci/eval/release-checks: init
Date: Sun, 18 May 2025 16:01:53 +0000
Message-ID: <406825.c2889070611@nixpkgs.nixlore.dev>
In-Reply-To: <406825@nixpkgs.nixlore.dev>
References: <406825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406825#issuecomment-2889070611
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The `get-merge-commit` workflow has increased massively in complexity. I feel like this took a wrong turn after the latest discovery, that different workflows for a single event are not guaranteed to run on the same merge commit (which still puzzles me).

Right, but I think this *is* a desirable change for consistency, mainly avoiding weird results in the kind of conditions we just observed. I’d be willing to split it into a separate PR. WDYT?

Regarding your idea: I like it in theory, but I’ll need to think about it a bit more.
