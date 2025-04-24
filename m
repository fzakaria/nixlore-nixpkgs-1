From: "BirdeeHub" <BirdeeHub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeWrapper: --add-flag and --append-flag arguments
Date: Thu, 24 Apr 2025 17:35:12 +0000
Message-ID: <400649.c2828364916@nixpkgs.nixlore.dev>
In-Reply-To: <400649@nixpkgs.nixlore.dev>
References: <400649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400649#issuecomment-2828364916
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > If you think the variables should expand at runtime in makeShellWrapper like the --add-flags arguments do
> 
> No, definitely not. `--add-flag` should be the default interface for adding verbatim arguments to the command line and should not be subject to _any_ kind of mangling.

ok.

Nice.

So the current behavior is correct then, it just needs cleanup.

I will work on the cleanups you suggest soon!

Thank you for taking the time to help me with this by the way!
