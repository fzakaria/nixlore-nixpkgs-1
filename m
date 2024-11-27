From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: fix flaky test
Date: Wed, 27 Nov 2024 21:14:56 +0000
Message-ID: <358227.c2504779852@nixpkgs.nixlore.dev>
In-Reply-To: <358227@nixpkgs.nixlore.dev>
References: <358227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358227#issuecomment-2504779852
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-24.11
git worktree add -d .worktree/backport-358227-to-staging-24.11 origin/staging-24.11
cd .worktree/backport-358227-to-staging-24.11
git switch --create backport-358227-to-staging-24.11
git cherry-pick -x f634fa26cc24f7a32913f5c6d8afedcfd80116eb
```
