From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: remove astsmtl as maintainer
Date: Thu, 26 Jun 2025 11:18:56 +0000
Message-ID: <417063.c3008129756@nixpkgs.nixlore.dev>
In-Reply-To: <417063@nixpkgs.nixlore.dev>
References: <417063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417063#issuecomment-3008129756
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-25.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-25.05
git worktree add -d .worktree/backport-417063-to-release-25.05 origin/release-25.05
cd .worktree/backport-417063-to-release-25.05
git switch --create backport-417063-to-release-25.05
git cherry-pick -x d606025d4b5ffad63f02781396c4bc79935a0ba8 8288977bb6166ef2750ba0a8d4ff718243e54766
```
