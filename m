From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mk-python-derivation: add pythonRelaxDepsHook
Date: Thu, 13 Jun 2024 17:10:41 +0000
Message-ID: <319573.c2166340630@nixpkgs.nixlore.dev>
In-Reply-To: <319573@nixpkgs.nixlore.dev>
References: <319573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319573#issuecomment-2166340630
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We are doing duplicated work. I'd have preferred your review on the original PR. Now we have two PRs.
> Also, I think, an empty list, false boolean, or invalid types should not trigger the hook. Doesn't look beautiful but has a purpose to it.
> Anyway, to solve the PR conflict, I'm closing my PR.

The hook itself shouldn't need that much baby sitting, it will only trigger if the value is true or is a list.
