From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci: Format `nixfmt` command prominently
Date: Sun, 19 Jan 2025 14:33:28 +0000
Message-ID: <373939.c2600886711@nixpkgs.nixlore.dev>
In-Reply-To: <373939@nixpkgs.nixlore.dev>
References: <373939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373939#issuecomment-2600886711
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@infinisil, not sure.

> > Off-topic: an example that rewrites history might be nice for larger ones, if someone could share something that works well.
> 
> #363759 :D

That seems either unsuitable or insufficiently documented.

> [`./run.sh` script](./run.sh) in this directory rebases the current branch onto a target branch,

Not what I want. I want to rewrite commits between `merge-base` and `HEAD`.

> See the header comment of that file to understand how to mark commits.

Marking commits?  I don't see why I would need that.

> This is convenient for resolving merge conflicts for pull requests after e.g. treewide reformats.

Not my use case. I just want to format my own commits. It's not a rebase.
