From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Update factorio to 2.0.39 (stable) / 2.0.40 (experimental)
Date: Sun, 16 Mar 2025 10:30:21 +0000
Message-ID: <389365.c2727321492@nixpkgs.nixlore.dev>
In-Reply-To: <389365@nixpkgs.nixlore.dev>
References: <389365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389365#issuecomment-2727321492
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-389365-to-release-24.11 origin/release-24.11
cd .worktree/backport-389365-to-release-24.11
git switch --create backport-389365-to-release-24.11
git cherry-pick -x 27008ddbb2eee8369187b3c101aa3867bae53ae4 5ac6a03d89930da60156bf07563b46414ff80d31 b0e0d97594e6566e8b30372add6ce7c785928653
```
