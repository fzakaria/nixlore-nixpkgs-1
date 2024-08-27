From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-24.05] Heroic Games Launcher: 2.14.1 -> 2.15.1
Date: Tue, 27 Aug 2024 03:44:25 +0000
Message-ID: <337312.c2311510609@nixpkgs.nixlore.dev>
In-Reply-To: <337312@nixpkgs.nixlore.dev>
References: <337312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337312#issuecomment-2311510609
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I backported `comet-gog` and the entire `pnpm` machinery in separate PRs. You’ll have to rebase this branch on the latest `release-24.05` to be able to build it. ofborg goes off what the tree will be after merging, rather than the `HEAD` of the PR branch.
