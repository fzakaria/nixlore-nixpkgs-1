From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stalwart-mail: package und use upstream systemd unit
Date: Fri, 31 May 2024 21:12:11 +0000
Message-ID: <313634.c2142983695@nixpkgs.nixlore.dev>
In-Reply-To: <313634@nixpkgs.nixlore.dev>
References: <313634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313634#issuecomment-2142983695
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-313634-to-release-24.05 origin/release-24.05
cd .worktree/backport-313634-to-release-24.05
git switch --create backport-313634-to-release-24.05
git cherry-pick -x dfa130e828fc1612621802c83618685a5b6dfe92 336232debdc95311595c1ce56ef8690dcd334eda
```
