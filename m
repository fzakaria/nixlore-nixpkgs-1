From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] chrony: 4.5 -> 4.6.1; move to by-name
Date: Wed, 09 Oct 2024 18:41:45 +0000
Message-ID: <346858.c2403043415@nixpkgs.nixlore.dev>
In-Reply-To: <346858@nixpkgs.nixlore.dev>
References: <346858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346858#issuecomment-2403043415
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vifino The convention is to not squash, but I think it's good like this and I appreciate the effort to split it into independent commits! This notably aligns with the [commit conventions](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions):

> Create a commit for each logical unit.

There's also this:

> If you have commits `pkg-name: oh, forgot to insert whitespace`: squash commits in this case. Use `git rebase -i`.

But this doesn't apply here, and I'm pretty sure there's no other guidelines that would imply having to squash the commits in this PR more, so I'd like to ask @fpletz to reconsider blocking on this. If there's a good reason to squash more in certain cases, we should discuss it separately and then amend the guidelines so we can refer to it, as suggested in [C4](https://rfc.zeromq.org/spec/42/#24-development-process) (search for "value judgments").
