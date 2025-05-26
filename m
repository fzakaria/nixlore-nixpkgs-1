From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ranger: 1.9.3-unstable-2023-08-23 -> 1.9.4, update script, tag in src, rm with lib
Date: Mon, 26 May 2025 09:21:36 +0000
Message-ID: <368588.c2909043842@nixpkgs.nixlore.dev>
In-Reply-To: <368588@nixpkgs.nixlore.dev>
References: <368588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368588#issuecomment-2909043842
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For the record I believe what happened here was an honest mistake. It looks like an accidental regression due to various factors that made it difficult to understand why a random commit was pinned rather than a 6 year old tag, not an intentional breaking change. But whatever, like I said, not my problem.

It was a honest mistake, I took a look at the PR and I can't see any mention that this PR is changing from the stable branch to a development branch (it is saying that there are developments in `master` but most people assume that `master` is the stable branch), and there was also no comment added to the package indicating that we should not go back to the stable releases. At that point is is fair to assume that a new release would be cut from the stable branch, but it seems this was not the case. Not every maintainer will take a close look at how the repo is either, and this is reflected by the fact that `@toonn` approved both PRs.

Being passive aggressive doesn't help to be honest, I just gave a suggestion in how we can improve the situation here. But you are free to do whatever you want.
