From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postgresql: improve local peer authentication with default map
Date: Sat, 10 May 2025 08:40:39 +0000
Message-ID: <404315.c2868636387@nixpkgs.nixlore.dev>
In-Reply-To: <404315@nixpkgs.nixlore.dev>
References: <404315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404315#issuecomment-2868636387
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ah, no, I made a mistake there. The default pg_hba rules need to look like this:

Fixed.

> > WDYT? Is that the direction you're thinking, too?
> 
> Ah yeah, that's a good idea. For me, this is mostly a way to control the usage of this in nixpkgs to a certain degree (see the problems of the Hydra module).
> 
> If others have special rules or prefer to write the verbatim variant, that's fine IMHO.

WDYT about doing this more structued way in a second step, after branch-off, too? I'd like to have a bit more room to get the design of those options right, also considering how to proceed with ensureUsers in the future etc.

I'd like to do what we currently have already before branch-off, though, to allow adding the pgBackRest module as well.

If you agree with that, what kind of documentation do you think we need for the current change in this PR?
