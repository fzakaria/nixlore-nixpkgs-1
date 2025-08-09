From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] easysnap: 0-unstable-2022-06-03 -> 0-unstable-2025-05-20
Date: Sat, 09 Aug 2025 10:21:18 +0000
Message-ID: <409152.c3170572065@nixpkgs.nixlore.dev>
In-Reply-To: <409152@nixpkgs.nixlore.dev>
References: <409152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409152#issuecomment-3170572065
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The contribution guidelines have some hints about this in Step 7: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#how-to-create-pull-requests

You will need to "rebase" your PR. As the guidelines say, you should do `git rebase --interactive` to squash your commits. You can `git commit --amend` to rewrite the commit message afterwards.
