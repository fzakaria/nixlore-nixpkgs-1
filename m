From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-23.11] vscode-utils: allow `hash` to be used in mktplcRef
Date: Fri, 19 Apr 2024 13:09:40 +0000
Message-ID: <305291.c2066545576@nixpkgs.nixlore.dev>
In-Reply-To: <305291@nixpkgs.nixlore.dev>
References: <305291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305291#issuecomment-2066545576
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The PR #301936 to be backported contains 2 commits. I do not see the backport of [710ddf0](https://github.com/NixOS/nixpkgs/commit/710ddf0ba9f0099822d904570c730a7b0337eb27) in this PR. Is this normal?

This PR is only back-porting the support for hash to stable.

The other commit does not cleanly merge. It needs a manual adaptation to reach your expectation of a smooth automatic back-port for all vscode-extensions from unstable. I don't have a solution for that at present moment.
