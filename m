From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixForLinking: init
Date: Tue, 25 Feb 2025 10:05:09 +0000
Message-ID: <384099.c2681421527@nixpkgs.nixlore.dev>
In-Reply-To: <384099@nixpkgs.nixlore.dev>
References: <384099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384099#issuecomment-2681421527
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (as far as I know) it doesn't aim to implement the same CLI.

That's beyond the point, I always planned to implement bits of compatible CLI with Tvix. It would be nice if we could do small progress rather than attempting to solve a full problem space without even a clear idea of what is in scope and what is not.

There's an existing usage of the Nix ABI/API, we would like in this PR to solve the problem. Can we keep more granular ABI/API in further PRs? I don't think we have a strong opinion on whether it should be cut into `nixForLinking`, `nixForNewStyleCli`, `nixForOldStyleCli`, `nixForUnstableCppAPI`, `nixForInProgressCAPI`. `nixForLinking` is a good start IMHO and I would appreciate it if any Nix maintainer could confirm this fresh name is sufficient for them.
