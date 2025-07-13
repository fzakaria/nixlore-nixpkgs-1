From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gale: 1.7.1 -> 1.8.6, switch to pnpm, add updateScript
Date: Sun, 13 Jul 2025 18:04:35 +0000
Message-ID: <424855.c3067200068@nixpkgs.nixlore.dev>
In-Reply-To: <424855@nixpkgs.nixlore.dev>
References: <424855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424855#issuecomment-3067200068
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for helping me maintain this package.
Do you, yourself, use the app?

Changes LGTM.
Could you to squash the two middle commits together, since one is just fixing the ordering.

(One possible solution is using `git rebase -i HEAD~3` and changing `pick` to `fixup` for the "fix formatting" commit)
