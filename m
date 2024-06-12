From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ffmpeg, ffmpeg_5: add patches for several CVEs
Date: Wed, 12 Jun 2024 09:34:12 +0000
Message-ID: <318912.c2162554576@nixpkgs.nixlore.dev>
In-Reply-To: <318912@nixpkgs.nixlore.dev>
References: <318912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318912#issuecomment-2162554576
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-23.11
git worktree add -d .worktree/backport-318912-to-staging-23.11 origin/staging-23.11
cd .worktree/backport-318912-to-staging-23.11
git switch --create backport-318912-to-staging-23.11
git cherry-pick -x 53ca42587f32f9cb663dc6c252f0517c7a6f66aa f959d366f1fc4276cf48891ec9cff1251badf4a0 59f7e20118f8d5b404a88cc0e3620bf83f348f7b
```
