From: "jackyliu16" <jackyliu16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_mongocxx:_3.8.2_=E2=86=92_3.10.2?=
Date: Wed, 03 Jul 2024 16:32:40 +0000
Message-ID: <324374.c2206759031@nixpkgs.nixlore.dev>
In-Reply-To: <324374@nixpkgs.nixlore.dev>
References: <324374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324374#issuecomment-2206759031
X-GitHub-Login: jackyliu16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Then you should use squash method in git rebase command to <del>merge these three commit into one.</del>.

which is basically
git rebase -i "lastest commit before you change"
change the first words for the commit you want to squash to previous
edit commit message or others.

finally use git push --force to override the commit in your branch (and it will be automatically update here)
