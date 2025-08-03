From: "liljamo" <liljamo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hare: 0.24.2 -> 0.25.2
Date: Sun, 03 Aug 2025 12:37:09 +0000
Message-ID: <425169.c3148394358@nixpkgs.nixlore.dev>
In-Reply-To: <425169@nixpkgs.nixlore.dev>
References: <425169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425169#issuecomment-3148394358
X-GitHub-Login: liljamo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Perhaps the usage of the `MakeFlags` or the `makeFlagsArray` env var may be a more nixy way of passing the C compiler flag.

I tried using those both, but I couldn't find a way to extend the existing `CFLAGS` array with them. Could be that I'm missing something and there is a way?
Another option would be to hardcode the flags from `config.mk` to the `makeFlags` array, I guess. I tried searching around in nixpkgs, and found a mix of both hardcoding and doing the echo thing that I came up with.
I don't really have a hard opinion on this, since I'm a new contributor here.


> one PR with one commit for every updated package

I've moved the hare bump here and closed the other PR. I also moved the note about the `hare tool` command, do you have any takes on that? Whether to include it in this here update, or do it separately?

As for the packages that use `hareHook`, I'll see about updating those that have already updated to 0.25.2, but we're probably going to be waiting a while, since 0.25.2 had breaking changes that affect all hare programs.
