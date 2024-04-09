From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] warp-terminal: 0.2024.03.26.08.02.stable_02 -> 0.2024.04.02.08.02.stable_01
Date: Tue, 09 Apr 2024 20:22:14 +0000
Message-ID: <302079.c2045987766@nixpkgs.nixlore.dev>
In-Reply-To: <302079@nixpkgs.nixlore.dev>
References: <302079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302079#issuecomment-2045987766
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-302079-to-release-23.11 origin/release-23.11
cd .worktree/backport-302079-to-release-23.11
git switch --create backport-302079-to-release-23.11
git cherry-pick -x e293b8a5128fe4381c681b35c3347fb364f5956a 93c767e3559ae45846e9b416fa4ef57eb0aa3fd8
```
