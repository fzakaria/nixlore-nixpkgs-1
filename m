From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gst_all_1.gst-plugins-good: restore support for dlopen libsoup on Darwin
Date: Sat, 22 Jun 2024 22:21:06 +0000
Message-ID: <317737.c2184213563@nixpkgs.nixlore.dev>
In-Reply-To: <317737@nixpkgs.nixlore.dev>
References: <317737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317737#issuecomment-2184213563
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-24.05
git worktree add -d .worktree/backport-317737-to-staging-24.05 origin/staging-24.05
cd .worktree/backport-317737-to-staging-24.05
git switch --create backport-317737-to-staging-24.05
git cherry-pick -x bdc870b17ac2f548120194415a67acebc4390441 f806d30ae28a1df7708f2b21ad186255d94d52ff
```
