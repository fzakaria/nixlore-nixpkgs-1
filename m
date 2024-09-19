From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] code2prompt v2.0.0
Date: Thu, 19 Sep 2024 10:36:57 +0000
Message-ID: <342973.c2360627874@nixpkgs.nixlore.dev>
In-Reply-To: <342973@nixpkgs.nixlore.dev>
References: <342973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342973#issuecomment-2360627874
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello @kodek, welcome to nixpkgs!

Two things - could you write a bit about the addition of the `perl` dependency? I've looked through https://github.com/mufeedvh/code2prompt/compare/v1.1.0...v2.0.0, but I can't find anything about it.

The other thing: we have a few [commit conventions](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#commit-conventions) that we try to follow as close as possible, in order to keep a clean git history. It has become quite important in order to be able to traverse the history for a repository of this size. Could you squash down your changes to a single commit with message `code2prompt: 1.1.0 -> 2.0.0`?

(also on a side note: be careful not to rebase or mess around with earlier commits, it tends to cause mass pings. You can mark the PR as draft if you're unsure, it will mitigate the pings despite pushing an erroneous squash/rebase)
