From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postfix: add slow domain
Date: Tue, 27 May 2025 15:32:52 +0000
Message-ID: <381789.c2913030591@nixpkgs.nixlore.dev>
In-Reply-To: <381789@nixpkgs.nixlore.dev>
References: <381789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381789#issuecomment-2913030591
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > And to go even further, this is already a widespread use in several professional settings.
> 
> Would those professional settings not know how to configure it themselves? If we added shortcuts for every way somebody might want to run a mail server we'd have a huge, unmaintainable module. What makes this one special enough that the NixOS module needs to have an abstraction for it, while not special enough for such an abstraction to exist in postfix?

Hi,

Sorry if my explanation is unclear. The idea here was not to add shortcuts for  my specific case but to simplify the original method with one that could also be more easily used in a professional environment. In any case, should you think this is of no help to the community, I would totally understand.

Best Regards
