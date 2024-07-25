From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Enforce nixfmt on new files and changed files that were already formatted
Date: Thu, 25 Jul 2024 07:02:38 +0000
Message-ID: <326407.c2249602901@nixpkgs.nixlore.dev>
In-Reply-To: <326407@nixpkgs.nixlore.dev>
References: <326407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326407#issuecomment-2249602901
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Running the suggested command (see below) resolves in no changes
> 
> Are you doing this in the nix shell introduced in #322512? That should provide a `nixpkgs` on your PATH locked to the same version used by the CI.
> 
> Also, just to eliminate the obvious, are you running the command from the right location for those relative paths?

I actually didn't use the `shell.nix`, because I wasn't aware of it. Thanks for pointing me in the right direction
Even though i don't really understand whats the difference between it and `nix-shell -p nixfmt-rfc-style` - Oh: I think it might be using an older version of nixfmt :thinking:
