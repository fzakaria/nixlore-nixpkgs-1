From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.webob: 1.8.7 -> 1.8.8
Date: Tue, 10 Sep 2024 13:59:59 +0000
Message-ID: <339326.c2340901278@nixpkgs.nixlore.dev>
In-Reply-To: <339326@nixpkgs.nixlore.dev>
References: <339326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339326#issuecomment-2340901278
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-24.05
git worktree add -d .worktree/backport-339326-to-staging-24.05 origin/staging-24.05
cd .worktree/backport-339326-to-staging-24.05
git switch --create backport-339326-to-staging-24.05
git cherry-pick -x 5097974f8e231d14862ed2def077cc7c775f608e 1a171ee732761a15ed743b9fe36b0e387c74f79b
```
