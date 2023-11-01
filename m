From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.elixir-lsp.vscode-elixir-ls: 0.17.1 -> 0.17.5
Date: Wed, 01 Nov 2023 13:30:17 +0000
Message-ID: <264548.c1788960735@nixpkgs.nixlore.dev>
In-Reply-To: <264548@nixpkgs.nixlore.dev>
References: <264548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264548#issuecomment-1788960735
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally.
```bash
git fetch origin release-23.05
git worktree add -d .worktree/backport-264548-to-release-23.05 origin/release-23.05
cd .worktree/backport-264548-to-release-23.05
git checkout -b backport-264548-to-release-23.05
ancref=$(git merge-base 46694560579971b7634f092890bb869b6ac2381d f13690fa88ea163cf10a323497a1846e6d6ae525)
git cherry-pick -x $ancref..f13690fa88ea163cf10a323497a1846e6d6ae525
```
