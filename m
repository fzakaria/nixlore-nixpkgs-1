From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/fcgiwrap: refactor to fix permissions
Date: Tue, 02 Jul 2024 19:55:31 +0000
Message-ID: <318599.c2204273613@nixpkgs.nixlore.dev>
In-Reply-To: <318599@nixpkgs.nixlore.dev>
References: <318599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318599#issuecomment-2204273613
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-318599-to-release-24.05 origin/release-24.05
cd .worktree/backport-318599-to-release-24.05
git switch --create backport-318599-to-release-24.05
git cherry-pick -x 41419ca2883f7a3294711faf4961d043868e27ef bf2ad6f48c95eea96768cc62dda7c6eb2097cbf4 022289f2fadb3a3bad83273cd45d8a3e4753991e 8101ae41f8cefce9e518a550881302c4f58a8c5b 3955eaf45015c9dd8a5a59412bf9c5e47b789a65 289c1585c2a1f9ff9e159cbcdab664620dc9f7b3 81f72015f0b96b1227a2de38409049fba0e73aad c5dc3e203410bc3bfc77182cd8c6955b1bd64cfd 51b246a1acd4ce4926b8a78e3e7e0e6927d546ff 2d8626bf0a35659a480c1a92bbd2682625a66e0f 3d10deb7a5631e057bb5d84b5a6bd8fdf361a00a
```
