From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chromium,chromedriver: 126.0.6478.182 -> 127.0.6533.72
Date: Fri, 26 Jul 2024 11:30:18 +0000
Message-ID: <330023.c2252565461@nixpkgs.nixlore.dev>
In-Reply-To: <330023@nixpkgs.nixlore.dev>
References: <330023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330023#issuecomment-2252565461
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-330023-to-release-24.05 origin/release-24.05
cd .worktree/backport-330023-to-release-24.05
git switch --create backport-330023-to-release-24.05
git cherry-pick -x 793613662146fe14937e8b42e083733bbe663428 b80f73df94770c316b206ac221215b464377c3ee 432cb6b1bbf4510c899474c4a1bdf9c7c966adfd
```
