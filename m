From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci/eval/release-checks: init
Date: Sat, 17 May 2025 20:33:42 +0000
Message-ID: <406825.c2888573260@nixpkgs.nixlore.dev>
In-Reply-To: <406825@nixpkgs.nixlore.dev>
References: <406825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406825#issuecomment-2888573260
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ... does this mean we effectively need to put both into the same workflow, because otherwise they are not guaranteed to have the same merge commit?

Nah, I'm trying out [`4b56ca2` (#406825)](https://github.com/NixOS/nixpkgs/pull/406825/commits/4b56ca2480cf908a8987c2cf0ea84c8424a64706) as a fix.

> Maybe it's effectively the same merge commit, but with a different hash, because it's recreated for every workflow with a slightly different timestamp?

It's not, it's recreated every time you reload the merge status by refreshing the PR page, or Whenever GitHub Feels Like It.
