From: "edermats32" <edermats32@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] czkawka-full: "init"
Date: Wed, 11 Sep 2024 09:03:40 +0000
Message-ID: <339359.c2343067625@nixpkgs.nixlore.dev>
In-Reply-To: <339359@nixpkgs.nixlore.dev>
References: <339359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339359#issuecomment-2343067625
X-GitHub-Login: edermats32
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @edermats32 can you please test it?

Sorry for taking so long to respond, didn't see you tagged me until now.
Anyway, I'm pretty new to Nix and Git in general.
How exactly do I test it?

Do i clone the nixpkgs repo and then run:

`git fetch origin pull/339359/head:pr-339359` 
`git checkout pr-339359`
`nix-build -A czkawka-full`
`nix-shell -p nixpkgs-review --run "nixpkgs-review pr 339359"`

and then test run the binary?

I did some research but didn't find a straight forward answer.
It might be me not being familiar enough with nix or just being blind though.
