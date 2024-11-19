From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wget: 1.24.5 -> 1.25.0
Date: Tue, 19 Nov 2024 09:06:31 +0000
Message-ID: <355837.c2485102168@nixpkgs.nixlore.dev>
In-Reply-To: <355837@nixpkgs.nixlore.dev>
References: <355837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355837#issuecomment-2485102168
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-355837-to-release-24.05 origin/release-24.05
cd .worktree/backport-355837-to-release-24.05
git switch --create backport-355837-to-release-24.05
git cherry-pick -x 1830f82831dd49ddfe3b323e60fe98cb90d00b7c a9b6686b4faa0a0b79b408bcaa67232344abab8b 0d59db6c85d9a142aacbe16816ecc611f7e41a14
```
