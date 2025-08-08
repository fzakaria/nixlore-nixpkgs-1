From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] poppler: 25.05.0 -> 25.07.0
Date: Fri, 08 Aug 2025 11:18:07 +0000
Message-ID: <424609.c3167530862@nixpkgs.nixlore.dev>
In-Reply-To: <424609@nixpkgs.nixlore.dev>
References: <424609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424609#issuecomment-3167530862
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-424609-to-release-25.05 origin/release-25.05
cd .worktree/backport-424609-to-release-25.05
git switch --create backport-424609-to-release-25.05
git cherry-pick -x f7fbe207f79f8af8529db61939e831a8c9d95351 71c84e007545533be67296465d02f1bb09c58595 a7e801b185f6d893fb4fae83f4c304195152d7a9
```
