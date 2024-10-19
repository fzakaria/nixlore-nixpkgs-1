From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-output-monitor: 2.1.3 -> 2.1.4
Date: Sat, 19 Oct 2024 15:06:50 +0000
Message-ID: <349160.c2423941627@nixpkgs.nixlore.dev>
In-Reply-To: <349160@nixpkgs.nixlore.dev>
References: <349160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349160#issuecomment-2423941627
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-349160-to-release-24.05 origin/release-24.05
cd .worktree/backport-349160-to-release-24.05
git switch --create backport-349160-to-release-24.05
git cherry-pick -x 56d03d86ed5f60465b721cfdadf9dfdde660416d
```
