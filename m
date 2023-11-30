From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs: set 29 as default version and remove 28
Date: Thu, 30 Nov 2023 11:17:31 +0000
Message-ID: <270558.c1833560318@nixpkgs.nixlore.dev>
In-Reply-To: <270558@nixpkgs.nixlore.dev>
References: <270558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270558#issuecomment-1833560318
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you provide your reason behind this?

There's always a little something broken. Emacs is a *huge* ecosystem, so that's pretty much a given. I think it's better to give the affected users a bit more time on this.

Additionally, we already have the infrastructure to support many versions of Emacs. We could technically probably go as low as 26 or 27 without any trouble whatsoever but that'd be a bit extreme. It's simply not a big problem to keep 28 around for a little while.

> I do not think it matters. We can always backport changes to stable releases, right?

Not this one as it updates the *default* version to a new major release.

It's not unheard of but certainly something that'd need approval of the release managers.
