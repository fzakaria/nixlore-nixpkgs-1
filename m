From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana-image-renderer: 3.11.5 -> 3.11.6
Date: Sat, 19 Oct 2024 06:02:10 +0000
Message-ID: <349635.c2423589092@nixpkgs.nixlore.dev>
In-Reply-To: <349635@nixpkgs.nixlore.dev>
References: <349635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349635#issuecomment-2423589092
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-349635-to-release-24.05 origin/release-24.05
cd .worktree/backport-349635-to-release-24.05
git switch --create backport-349635-to-release-24.05
git cherry-pick -x 06901941793d8249c4758aa7b78bf49902d59277
```
