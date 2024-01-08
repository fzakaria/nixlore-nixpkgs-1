From: "github-actions" <github-actions@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/pam: Add option for ssh-agent auth's trusted authorized_keys files
Date: Mon, 08 Jan 2024 16:42:40 +0000
Message-ID: <277620.c1881445399@nixpkgs.nixlore.dev>
In-Reply-To: <277620@nixpkgs.nixlore.dev>
References: <277620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277620#issuecomment-1881445399
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `release-23.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin release-23.11
git worktree add -d .worktree/backport-277620-to-release-23.11 origin/release-23.11
cd .worktree/backport-277620-to-release-23.11
git switch --create backport-277620-to-release-23.11
git cherry-pick -x a46ea51ca3b5c57db08978a5bde3910bccada760 822c0a86bd3b3c877177e2284a5cfc9222b365cc 9ed1423dcf61aa33e0192dd396b216cd02bd505c b917ee427a9536d352402995641430083f2acf6d 2eac5106f1f9628025e9b1bf269f25642ff9690c
```
