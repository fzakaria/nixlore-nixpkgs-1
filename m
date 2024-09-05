From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/orca: init, enable by default on Plasma
Date: Thu, 05 Sep 2024 11:02:03 +0000
Message-ID: <339069.c2331232461@nixpkgs.nixlore.dev>
In-Reply-To: <339069@nixpkgs.nixlore.dev>
References: <339069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339069#issuecomment-2331232461
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-339069-to-release-24.05 origin/release-24.05
cd .worktree/backport-339069-to-release-24.05
git switch --create backport-339069-to-release-24.05
git cherry-pick -x 64da401049acb33e3d2001ac968a7c335c080a3c 0f03350dc943ff678662064292418c8deebd4e6c cda3c82d92197513fcdb61a8ba725cf595703c46 029879164de6cf6e6517a5fbb9ed6f16df1c9cfe 69d2dc4d43a65d8f97368c6b0df4611a7f518360 5a4ee0a587d577a595902e5ece0462c0f0b7287b
```
