From: "tcheronneau" <tcheronneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/quickwit: init
Date: Sat, 04 May 2024 18:29:30 +0000
Message-ID: <307808.c2094340184@nixpkgs.nixlore.dev>
In-Reply-To: <307808@nixpkgs.nixlore.dev>
References: <307808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307808#issuecomment-2094340184
X-GitHub-Login: tcheronneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @tcheronneau Great!
> 
> It needs some minor changes though, most importantly that the test actually works. The goal for that is that one can run:
> 
> ```
> NIX_PATH=nixpkgs=. nix-build --no-out-link -A quickwit.tests
> ```
> 
> To get that to work, your PR was missing a couple entries, such as in the global list of services, and the global list of tests.
> 
> I've pushed a commit for that, please take a look. (You need to squash it before final merge.)
> 
> For me the test doesn't pass yet though.

This works for me.
