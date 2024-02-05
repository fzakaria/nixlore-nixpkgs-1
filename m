From: "kalekseev" <kalekseev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruff-lsp: add `meta.mainProgram`
Date: Mon, 05 Feb 2024 06:25:29 +0000
Message-ID: <285782.c1926307925@nixpkgs.nixlore.dev>
In-Reply-To: <285782@nixpkgs.nixlore.dev>
References: <285782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285782#issuecomment-1926307925
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Darn it, I rebased to squash and it added my name to a bunch of commits I know nothing about. What caused this, and how do I make it stop? Will appreciate any help @drupol

staying on this branch run `git rebase HEAD^ --onto=master` it will place the last commit on top of the master branch
