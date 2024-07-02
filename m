From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/snapper: add snapper opts
Date: Tue, 02 Jul 2024 12:28:18 +0000
Message-ID: <321237.c2203035967@nixpkgs.nixlore.dev>
In-Reply-To: <321237@nixpkgs.nixlore.dev>
References: <321237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321237#issuecomment-2203035967
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @Djabx Would you make the asked changes?
> 
> I could... 

Thanks for your understanding. And I'm sorry for this unfortunate regression event.

> but I'm not sure what changes ?

Sure, we should clarify what should be done.

> Should we revert from the release-24.05 ? 

Since `piegamesde` requested the revert. It is reverted now.
Let's fix whatever is needed and move forward again.

> Allow int values ? Require int values ?

My guess is, `piegamesde` wants it to be int value, as required, not optionally.

> Should I change generate a config file with quotes ?

Seems so.

> Should we move to your suggestion @superherointj (cf: https://github.com/NixOS/nixpkgs/pull/321237/files#r1647653048 ) ? I think it would be a greatter breaking change, but maybe for a better good.

Please disregard my initial suggestion.
