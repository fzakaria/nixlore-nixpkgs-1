From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] php: 8.1.27 -> 8.1.28, 8.2.17 -> 8.2.18, 8.3.4 -> 8.3.6, fix CVE-2024-2756, CVE-2024-3096, CVE-2024-2757
Date: Sat, 13 Apr 2024 07:23:06 +0000
Message-ID: <303711.c2053555595@nixpkgs.nixlore.dev>
In-Reply-To: <303711@nixpkgs.nixlore.dev>
References: <303711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303711#issuecomment-2053555595
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-303711-to-release-23.11 origin/release-23.11
cd .worktree/backport-303711-to-release-23.11
git switch --create backport-303711-to-release-23.11
git cherry-pick -x d12c76c716f4494ff3b95b3e0d5977b267285baa 147dffac94cb987f6b91c74b93ed32b6eb390bcc c6e4e7221879e24ef98ee8adf7b77eabd2251070
```
