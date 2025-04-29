From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thunderbird-bin-unwrapped: 128.9.1esr -> 128.9.2esr
Date: Tue, 29 Apr 2025 12:23:55 +0000
Message-ID: <400181.c2838614808@nixpkgs.nixlore.dev>
In-Reply-To: <400181@nixpkgs.nixlore.dev>
References: <400181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400181#issuecomment-2838614808
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport failed for `staging-24.11`, because it was unable to cherry-pick the commit(s).

Please cherry-pick the changes locally and resolve any conflicts.
```bash
git fetch origin staging-24.11
git worktree add -d .worktree/backport-400181-to-staging-24.11 origin/staging-24.11
cd .worktree/backport-400181-to-staging-24.11
git switch --create backport-400181-to-staging-24.11
git cherry-pick -x 6d9c4ccbbe06696cc15d7107057833807a742dd7
```
