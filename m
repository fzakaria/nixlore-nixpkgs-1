From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] php83: 8.3.11 -> 8.3.12, php82: 8.2.23 -> 8.2.24, php81: 8.1.29 -> 8.1.30
Date: Sat, 28 Sep 2024 19:02:15 +0000
Message-ID: <344937.c2380866708@nixpkgs.nixlore.dev>
In-Reply-To: <344937@nixpkgs.nixlore.dev>
References: <344937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344937#issuecomment-2380866708
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-344937-to-release-24.05 origin/release-24.05
cd .worktree/backport-344937-to-release-24.05
git switch --create backport-344937-to-release-24.05
git cherry-pick -x 27f1613fd0124ae2fdeb30689422e66f077dfe0d 922f9d74de207dc12fceb8ca3c7c108b7d39cfcb bb8164e2620ab83e4dbff753107be1af7c66d923 5c8b1b25bf33171b2cbd08dd248652049e802ae5
```
