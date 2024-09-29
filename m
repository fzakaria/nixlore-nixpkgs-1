From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gmt: 6.4.0 -> 6.5.0
Date: Sun, 29 Sep 2024 19:06:30 +0000
Message-ID: <340707.c2381525803@nixpkgs.nixlore.dev>
In-Reply-To: <340707@nixpkgs.nixlore.dev>
References: <340707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340707#issuecomment-2381525803
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For the automatic update, I still have doubts 😅 . Without the `updateScript`, this command fails:

Haha I'm sorry, but when I said "automatic updaters", I meant only [`nix-update`](https://github.com/Mic92/nix-update) and [`nixpkgs-update`](https://github.com/nix-community/nixpkgs-update). `nix-shell maintainers/scripts/update.nix --argstr package gmt` is an update script, but I wouldn't call it automatic one :).

> Maybe I'm misunderstanding how ofborg detects these updates though. Do you know how it does?

Are you wondering how ofborg detects which packages to build when it runs it's evaluation on a PR? Because that is [documented in it's README](https://github.com/NixOS/ofborg?tab=readme-ov-file#automatic-building), but ofborg doesn't commit any updates at all.

> It seems fine, but @sikmir is the current maintainer and has already participated in this thread 😆 So I let him approve...
> 
> For the maintainer change, we can see later if @sikmir approves to have this under the whole geospatial team (which he is part of ).

OK, you can still give your approval, and we'll give him until next week to respond. I suspect that he has done the minimum required, which is not obvious at all, which is to notify me that another gmt related PR (yours) is happening, but I still suspect he cannot spare time to review this. Let's hope that I'm wrong :).
