From: "zimward" <zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] git-blame-someone-else: init at 0-unstable-2018-06-13
Date: Sun, 13 Oct 2024 03:40:38 +0000
Message-ID: <348184.c2408806655@nixpkgs.nixlore.dev>
In-Reply-To: <348184@nixpkgs.nixlore.dev>
References: <348184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348184#issuecomment-2408806655
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > You should also add yourself as a `maintainer` see [0ea5824](https://github.com/NixOS/nixpkgs/commit/0ea582475dc48b834ce00bd38b0e64db5b7507fb) if you need a reference. And your git-history needs some `git rebase -i HEAD~11`
> > EDIT: grammar is hard apparently.
> 
> I'll rebase in a moment once I figure out why git is calling HEAD~11 invalid :(

sorry i forgot that HEAD can fail when referring to your commit. I suggest using the first commit hash before your first commit instead of it. That way you can squash them fully as that needs a base commit to be picked.
