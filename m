From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] GNOME updates 2024-01-07
Date: Wed, 10 Jan 2024 19:06:45 +0000
Message-ID: <279315.c1885462341@nixpkgs.nixlore.dev>
In-Reply-To: <279315@nixpkgs.nixlore.dev>
References: <279315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279315#issuecomment-1885462341
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-279315-to-release-23.11 origin/release-23.11
cd .worktree/backport-279315-to-release-23.11
git switch --create backport-279315-to-release-23.11
git cherry-pick -x e0612199110bdaddb93d4c10e9568c3834f56c8b 32eaad55ff6e56be06768461beebd40c4e9f85af e75a471cf6b3ce5d49f94b66650c1dacf4548838 ab4a44cd73d16abbe9773e52ddaf4e6da9ea12a6 c6a8328bcfc7638a4afce7ce0da35e2c2c3fd081 fa9355cc18a4fc0dd6d3ab3d5202406881bea1f2 27fe24d5a70190f79f9cab36ff30325895e827dd 1c83fb9294b6f4f21902b6c79618eefb3affb6f5 e65466e20f779ebad4f4911c8ec466b4379ddcd9 47f483b1708103119d30cc56a47070696efc44c4 dbfe04d85412da86cd26d45fb7ba3c3417cf01f6 01dbc95b2d9e7c73667c90dbc3b63f06b9d345a7
```
