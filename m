From: "phip1611" <phip1611@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: init ansi module
Date: Tue, 21 Nov 2023 13:06:38 +0000
Message-ID: <267189.c1820891782@nixpkgs.nixlore.dev>
In-Reply-To: <267189@nixpkgs.nixlore.dev>
References: <267189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267189#issuecomment-1820891782
X-GitHub-Login: phip1611
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > PS: Last but not least, this interface can also be used to disable ansi escape sequences based on environment variables (such as `$TERM`).
> 
> that would impure and we don't have this right now, so I would skip that for now.

The idea was inspired by this here: https://github.com/NixOS/nixpkgs/blob/22.05/lib/trivial.nix#L341

This is also a ENV var that changes behavior. However, there is a big difference between aborting early and doing impure evaluations, indeed.
