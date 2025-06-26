From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catalyst-browser: drop
Date: Thu, 26 Jun 2025 03:16:09 +0000
Message-ID: <419922.c3006900335@nixpkgs.nixlore.dev>
In-Reply-To: <419922@nixpkgs.nixlore.dev>
References: <419922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419922#issuecomment-3006900335
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-419922-to-release-24.11 origin/release-24.11
cd .worktree/backport-419922-to-release-24.11
git switch --create backport-419922-to-release-24.11
git cherry-pick -x 3bb1754d41436cab99d60c3ba887bb2f390c273d
```
