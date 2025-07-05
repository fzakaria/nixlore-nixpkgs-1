From: "Zaczero" <Zaczero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] postgresql_18: init at 18beta1
Date: Sat, 05 Jul 2025 09:59:40 +0000
Message-ID: <411958.c3038662646@nixpkgs.nixlore.dev>
In-Reply-To: <411958@nixpkgs.nixlore.dev>
References: <411958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411958#issuecomment-3038662646
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please don't merge master back into this branch to resolve conflicts - rebase this PR's branch on latest master instead. Otherwise the history after merge will have even more nesting. Rebasing this on master once more should get rid of the merge commit.

Okay. Should I prefer rebase during all future work on nixpkgs? I don't have any strong preference toward rebase vs merge except that rebase has more linear history but sometimes requires a tad more work to complete.
