From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] postgresql: 12.17 -> 12.18, 13.13 -> 13.14, 14.10 -> 14.11, 15.5 -> 15.6, 16.1 -> 16.2
Date: Fri, 09 Feb 2024 09:27:53 +0000
Message-ID: <287353.c1935590996@nixpkgs.nixlore.dev>
In-Reply-To: <287353@nixpkgs.nixlore.dev>
References: <287353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287353#issuecomment-1935590996
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-23.11
git worktree add -d .worktree/backport-287353-to-staging-23.11 origin/staging-23.11
cd .worktree/backport-287353-to-staging-23.11
git switch --create backport-287353-to-staging-23.11
git cherry-pick -x 625f00d75328a73d36c7f21bc15921115b991e68 aa9a97dc17758d9bea4bc0a2db80ac099e53fef1 60a659a0c3fdbc1e78108046d50b060b080a4bad 2ad23c3f31409d01fd4fcc8afdd8b21dcd32de15 cbb254b9f0db9572d3294c46c8b641e57df6adba 2526c59458774d19f3faf290ad70ce6f6f01d24d
```
