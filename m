From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gcc: fix build Darwin builds on staging-next
Date: Wed, 08 Nov 2023 05:29:30 +0000
Message-ID: <265935.r1719387776@nixpkgs.nixlore.dev>
In-Reply-To: <265935@nixpkgs.nixlore.dev>
References: <265935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265935#pullrequestreview-1719387776
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

There is **way** too much going on at once in this PR.  Much of it is not Darwin-specific, so it doesn't belong in a PR titled "fix Darwin builds".  A bunch of stuff in here has no justification for going directly to `staging-next`, hours/days before the very last pre-branchoff merge of `staging-next` into staging.

Come on, this is not the right way to do this.
