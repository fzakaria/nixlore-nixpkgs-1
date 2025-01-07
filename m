From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Reformat Nixpkgs
Date: Tue, 07 Jan 2025 21:54:54 +0000
Message-ID: <322520.c2576296733@nixpkgs.nixlore.dev>
In-Reply-To: <322520@nixpkgs.nixlore.dev>
References: <322520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322520#issuecomment-2576296733
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The problem is that nothing forces CI to rerun before the PR can be merged, even if the formatter version has changed on master.

This could also be solved by a merge-queue, that runs CI on the merge-commit before actually merging. E.g.  [GitHub's](https://docs.github.com/en/repositories/configuring-branches-and-merges-in-your-repository/configuring-pull-request-merges/managing-a-merge-queue) or [Mergify's](https://docs.mergify.com/merge-queue/) queues.

But that's its own can of worms. And as we already saw in https://github.com/NixOS/org/issues/39, it would need to be approached with caution.

EDIT: I just realised you'd already said this yourself in the message I was replying to...
