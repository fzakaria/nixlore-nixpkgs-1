From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] [Backport release-24.11] ceph: 19.2.0 -> 19.2.1
Date: Sun, 23 Mar 2025 23:54:57 +0000
Message-ID: <388087.c2746561048@nixpkgs.nixlore.dev>
In-Reply-To: <388087@nixpkgs.nixlore.dev>
References: <388087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388087#issuecomment-2746561048
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The proper way to do it, is to cherry-pick each commit from master with `-x`. Then the "check cherry-picks" job will confirm that the picks are the same as on master.

Aight, thank you very much, should be fine now, I hope, given I used interactive rebase with rewording to add the line myself, though I did diff every single commit to make sure nothing but the added line in the commit message as well as potentially line numbers changed.

> (needs a rebase anyway, to trigger eval once more)

Done.
