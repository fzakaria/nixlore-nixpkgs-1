From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] stats: format with nixfmt-rfc-style; stats: refactor updateScript; stats: remove with lib; from meta; stats: sort meta alphabetically; stats: 2.10.13 -> 2.10.14;
Date: Tue, 21 May 2024 05:46:45 +0000
Message-ID: <313217.c2121791174@nixpkgs.nixlore.dev>
In-Reply-To: <313217@nixpkgs.nixlore.dev>
References: <313217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313217#issuecomment-2121791174
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-313217-to-release-23.11 origin/release-23.11
cd .worktree/backport-313217-to-release-23.11
git switch --create backport-313217-to-release-23.11
git cherry-pick -x 6e5ba8cdbbcf65c883d3d1d16eda7551e1a2a7b2 53081d312162fd5fa32cb98b61ad333bfca95cf2 a2cb6b674c329c68d79738d2d60bc51f26df68cf c0b5df5225126f9a9a58ea3aef33d7d79aae2b0a a82dda38027d0b735e864a6d0bb49c8bf3580cfe
```
