From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] supersonic: 0.8.2 -> 0.9.0
Date: Sun, 28 Jan 2024 18:13:22 +0000
Message-ID: <284298.c1913679428@nixpkgs.nixlore.dev>
In-Reply-To: <284298@nixpkgs.nixlore.dev>
References: <284298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284298#issuecomment-1913679428
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-284298-to-release-23.11 origin/release-23.11
cd .worktree/backport-284298-to-release-23.11
git switch --create backport-284298-to-release-23.11
git cherry-pick -x 019c26e90b469dca4c1f44067edecc24df41ddd5
```
