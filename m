From: "inclyc" <inclyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Discussion] How to use linter (`nixf`) to standardize the usage of `with`?
Date: Mon, 29 Jul 2024 23:31:52 +0000
Message-ID: <330563.c2257181593@nixpkgs.nixlore.dev>
In-Reply-To: <330563@nixpkgs.nixlore.dev>
References: <330563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330563#issuecomment-2257181593
X-GitHub-Login: inclyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `with pkgs;` maybe, but the consensus about `with lib;` at the top-level is definitely to remove it.
> 
> (Even `meta = with lib;` doesn't have a serious technical argument against it yet, that I've seen in the past _year_...)

I mean `lib` as a variable used in `with xxx; `, e.g. `with pkgs; lib.mkHiPrio foo`.
