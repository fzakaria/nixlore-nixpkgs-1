From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] firefox-{beta,devedition}{-bin}-unwrapped: 123.0b9 -> 124.0b2
Date: Thu, 29 Feb 2024 06:12:49 +0000
Message-ID: <292132.c1970476149@nixpkgs.nixlore.dev>
In-Reply-To: <292132@nixpkgs.nixlore.dev>
References: <292132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292132#issuecomment-1970476149
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-292132-to-release-23.11 origin/release-23.11
cd .worktree/backport-292132-to-release-23.11
git switch --create backport-292132-to-release-23.11
git cherry-pick -x f6658524b989ade3041d4013ea7b5ea5ce24cd5a 77e3e948be4c3364c9e47aa2fc23b92550853f12 91befadcd4bed0be11aabef5073ff914d8f3f427 e903dad77ba3a97f0ec9944abd45dc8dcf6253d1
```
