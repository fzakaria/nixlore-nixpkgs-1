From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oink: init at 1.1.1
Date: Tue, 02 Jul 2024 11:07:24 +0000
Message-ID: <313466.c2202773225@nixpkgs.nixlore.dev>
In-Reply-To: <313466@nixpkgs.nixlore.dev>
References: <313466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313466#issuecomment-2202773225
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-313466-to-release-24.05 origin/release-24.05
cd .worktree/backport-313466-to-release-24.05
git switch --create backport-313466-to-release-24.05
git cherry-pick -x dd846b37bc57af7a755394c78fef9544231e28b8 20fc095a1cfbbd570557220e14ecb8b69ee143c0
```
