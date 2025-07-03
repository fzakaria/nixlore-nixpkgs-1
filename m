From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paretosecurity: 0.2.36 -> 0.2.37
Date: Thu, 03 Jul 2025 16:29:25 +0000
Message-ID: <422109.c3032874023@nixpkgs.nixlore.dev>
In-Reply-To: <422109@nixpkgs.nixlore.dev>
References: <422109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422109#issuecomment-3032874023
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-422109-to-release-25.05 origin/release-25.05
cd .worktree/backport-422109-to-release-25.05
git switch --create backport-422109-to-release-25.05
git cherry-pick -x 53c316d5e795a062e1e0aa60c87c6d27727551ba
```
