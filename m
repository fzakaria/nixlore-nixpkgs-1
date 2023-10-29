From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] monophony: init at 2.3.0
Date: Sun, 29 Oct 2023 20:40:45 +0000
Message-ID: <263242.c1784219418@nixpkgs.nixlore.dev>
In-Reply-To: <263242@nixpkgs.nixlore.dev>
References: <263242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263242#issuecomment-1784219418
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How can i rebase my pr without a commit?

my git skills are not the best. i'd suggest create a new branch to test on.

```
git switch -c my_test_branch init_monophony
```
then do stuff and see if the git log looks correct. and when it doesn't just delete the branch `git branch -D my_test_branch` and try again.
