From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: set `FD_SETSIZE` and `DARWIN_UNLIMITED_SELECT` on darwin
Date: Thu, 20 Mar 2025 22:05:55 +0000
Message-ID: <391407.c2741772427@nixpkgs.nixlore.dev>
In-Reply-To: <391407@nixpkgs.nixlore.dev>
References: <391407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391407#issuecomment-2741772427
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Here's one example of why the `ulimit` is set to 1024 by default.
> 
> https://unix.stackexchange.com/questions/37156/fork-bomb-on-a-mac

This link (fork boom) is not relevant here because this PR does not change `ulimit`.

@opsroller You repeatedly avoid directly answering [these questions][1] about "severe performance impacts".  This PR did not reach any channels at the time of your writing.  You keep posting unrelated links.  After seeing all these, I have to admit that I believe this PR does not "introduce severe performance impacts when using emacs on battery".

[1]: https://github.com/NixOS/nixpkgs/pull/391407#issuecomment-2741469832
