From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] peertube: 5.2.1 -> 6.0.3
Date: Thu, 28 Mar 2024 18:41:14 +0000
Message-ID: <273769.c2025878701@nixpkgs.nixlore.dev>
In-Reply-To: <273769@nixpkgs.nixlore.dev>
References: <273769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273769#issuecomment-2025878701
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-273769-to-release-23.11 origin/release-23.11
cd .worktree/backport-273769-to-release-23.11
git switch --create backport-273769-to-release-23.11
git cherry-pick -x 00e4bf4d026bf4dcc28ebf559770e90b1c92ce36 6e61227199263919fa1dafe5ef1d976718053eac 1bdbfd5778114ea49b94be97bd99ba3b3be394f3 b0b1f7347376cede73bbdc51756d4843c6721cb4 937220442c4c20a1b37add5387f20294b34e18f7
```
