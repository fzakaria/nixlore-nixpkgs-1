From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xar: 1.6.1 -> 498
Date: Sun, 11 Aug 2024 12:15:20 +0000
Message-ID: <329721.c2282740124@nixpkgs.nixlore.dev>
In-Reply-To: <329721@nixpkgs.nixlore.dev>
References: <329721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329721#issuecomment-2282740124
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Have you considered forking the upstream repository so that other distros can source these fixes more easily and we don’t have to maintain them as a set of raw .patch files?

There are two downsides to maintaining a fork:

1. It’s effectively its own project. If the repo is public, people will submit issues and PRs. That’s potentially more work. I opted not to do that with my cctools and ld64 for that reason.
2. Apple releases code dumps, which become increasingly difficult to integrate as patches diverge your fork from upstream (see also: cctools-port, which is having this problem). It’s easier to rebase patches on top of a new dump, but you can’t do that in a repo due to rewriting history.
