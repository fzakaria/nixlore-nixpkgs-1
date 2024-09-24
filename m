From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] electron: 30.4.0 -> 30.5.1, 31.4.0 -> 31.6.0, 32.1.1 -> 32.1.2
Date: Tue, 24 Sep 2024 11:22:07 +0000
Message-ID: <341531.c2370981854@nixpkgs.nixlore.dev>
In-Reply-To: <341531@nixpkgs.nixlore.dev>
References: <341531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341531#issuecomment-2370981854
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-24.05`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-24.05
git worktree add -d .worktree/backport-341531-to-release-24.05 origin/release-24.05
cd .worktree/backport-341531-to-release-24.05
git switch --create backport-341531-to-release-24.05
git cherry-pick -x 96c71b8582bbf8cf6a0443165a2307892f43680b 187622dbe9c069027f0c9086b6f0c58f7c8d3dee 16abda51cc158e1cb458e5e577721c235bbded24 aac049aa0a527a8ce09fdd994bccc2bf8fa7f977 501ef2601d4f20cfd28d22c0aa6384f5c4145274 5ab6c220a82be65db9abceb7204475b529278281 18057beedeb68f634c2ec5b7502b816429de653d c6ce5bd4ab657df958ebd6f38723f81c5546a661
```
