From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql_16: 16.4 -> 16.5
Date: Fri, 15 Nov 2024 09:52:40 +0000
Message-ID: <355974.c2478404011@nixpkgs.nixlore.dev>
In-Reply-To: <355974@nixpkgs.nixlore.dev>
References: <355974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355974#issuecomment-2478404011
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-24.11
git worktree add -d .worktree/backport-355974-to-staging-24.11 origin/staging-24.11
cd .worktree/backport-355974-to-staging-24.11
git switch --create backport-355974-to-staging-24.11
git cherry-pick -x 797b544bda2f9b921c9757c422aa68a1de1b431b
```
