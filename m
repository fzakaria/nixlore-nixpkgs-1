From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] graphicsmagick: 1.3.42 -> 1.3.43
Date: Mon, 25 Mar 2024 20:31:14 +0000
Message-ID: <298535.c2018861226@nixpkgs.nixlore.dev>
In-Reply-To: <298535@nixpkgs.nixlore.dev>
References: <298535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298535#issuecomment-2018861226
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-298535-to-release-23.11 origin/release-23.11
cd .worktree/backport-298535-to-release-23.11
git switch --create backport-298535-to-release-23.11
git cherry-pick -x 1bde61517c73e3cdaee47ca351de657e545b353b 8b908e4babf6856f2f174b647bbf8b283d3abfb3 94723d06510339297c84acc39abe4b4e4704522a 7bfecb71e37a0ca6a722ed9117ca0b09517c0cdd cdf0640f87de7c94d172bcc6923e0e53bfb6e61b 08d1d8496cafebdbc3bdd002cea287d6f25696d8 dd65942c9a5a6d1904645b7770a862576d8a0997
```
