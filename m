From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: migrate fetchgit `rev = "refs/tags/..."` to `tag`
Date: Fri, 03 Jan 2025 21:38:28 +0000
Message-ID: <368177.c2569850327@nixpkgs.nixlore.dev>
In-Reply-To: <368177@nixpkgs.nixlore.dev>
References: <368177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368177#issuecomment-2569850327
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran the revised script overnight (added to OP), which now also ensures that only one line matches `rev = "refs/tags/(.*)";` in the each file.
https://github.com/NixOS/nixpkgs/pull/369506 resulted in 600 additional migrations.
I then rebased it on master and fixed 41 conflicting files, some of which already got migrated.
[Here is the part of the PR I made manually](https://gist.github.com/pbsds/2c75ae009b2e20c5f7b98a02b9876def)
I then fixed [7 more conflicts](https://gist.github.com/pbsds/a82eee0c7fcf313430184579ede9942c
).

I'll let this sit here until at least 00:00 UTC+1, fix conflicts, push, wait for eval, and self-merge.
I'll then cherry-pick the change onto staging.
