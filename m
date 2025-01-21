From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] awsume: install correct Zsh autocompletion
Date: Tue, 21 Jan 2025 21:22:35 +0000
Message-ID: <373140.c2605766082@nixpkgs.nixlore.dev>
In-Reply-To: <373140@nixpkgs.nixlore.dev>
References: <373140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373140#issuecomment-2605766082
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.11
git worktree add -d .worktree/backport-373140-to-release-24.11 origin/release-24.11
cd .worktree/backport-373140-to-release-24.11
git switch --create backport-373140-to-release-24.11
git cherry-pick -x 92371eb1be5e392cfeaa9054db7de1f9058a9033 795cbd1a76100c637500289fd64c079feec70f9b
```
