From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-public-api: 0.35.0 -> 0.35.1
Date: Fri, 21 Jun 2024 21:26:45 +0000
Message-ID: <321200.c2183484587@nixpkgs.nixlore.dev>
In-Reply-To: <321200@nixpkgs.nixlore.dev>
References: <321200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321200#issuecomment-2183484587
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-321200-to-release-23.11 origin/release-23.11
cd .worktree/backport-321200-to-release-23.11
git switch --create backport-321200-to-release-23.11
git cherry-pick -x 50d79cd04026320e3250d1b796bcc1bbdf9c4958
```
