From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos-rebuild: add lib to repl to make debugging even easier
Date: Fri, 19 Jan 2024 11:29:46 +0000
Message-ID: <279170.c1900238797@nixpkgs.nixlore.dev>
In-Reply-To: <279170@nixpkgs.nixlore.dev>
References: <279170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279170#issuecomment-1900238797
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-279170-to-release-23.11 origin/release-23.11
cd .worktree/backport-279170-to-release-23.11
git switch --create backport-279170-to-release-23.11
git cherry-pick -x 50d0eb6c9f5cf3020bae9deddd873f89dc779ee2 8e934650ce9ab7b0276fb1bbf4c72d85f2ab4d92 8be52599b7074027d7614eab8f4eb8d29b8f72ab 71154a6e3046f58517941f7144062adec27e2316 d059ce52ceb58edf61dfd55aaa4cab0546aac916
```
