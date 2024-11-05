From: "PaulGrandperrin" <PaulGrandperrin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perfect_dark: init at 0-unstable-2025-08-25
Date: Tue, 05 Nov 2024 09:13:11 +0000
Message-ID: <306767.c2456628198@nixpkgs.nixlore.dev>
In-Reply-To: <306767@nixpkgs.nixlore.dev>
References: <306767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306767#issuecomment-2456628198
X-GitHub-Login: PaulGrandperrin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Every day the `lib.licenses.illegal` becomes less and less of a meme.
> I'm not a lawyer; I can't say for sure if this is illegal or not, but it sure *feels like it*. Still, since Hydra won't redistribute it, it's probably fine, and my completely unbiased opinion on the game tells me Perfect Dark on PC is worth the lawsuit.

I don't remember why but it's really not so obvious that it's illegal. If I find the explanation again, i'll post it here.

But yeah, this port is really well done and the game is great !

In the end, NixOS would only host and distribute this nix expression so I think it's pretty safe.

> 
> This looks good to me, but some chores need to be taken care of:
> - The latest commit needs to be squashed with the package `init` commit.
> - `nixfmt` should be applied to the file.

Yeah, I was waiting in case you had other things to add before doing that.
