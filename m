From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/gnome-keyring: add SSH support by exporting SSH_AUTH_SOCK
Date: Sun, 19 May 2024 16:52:38 +0000
Message-ID: <310978.c2119298701@nixpkgs.nixlore.dev>
In-Reply-To: <310978@nixpkgs.nixlore.dev>
References: <310978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310978#issuecomment-2119298701
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > An option for setting `SSH_AUTH_SOCK` would definitely be nice — I use 1Password as my SSH signer at the moment and that also requires setting `SSH_AUTH_SOCK`. Having a dedicated option for that would allow both GNOME Keyring and 1Pass to use the same mechanism which should make things much simpler
> 
> I agree. Is this the right place for this or should I open a new issue? Could I propose a solution with a commit?

I think it's reasonable to add it in this PR and then change the title (therefore repurpose) the PR to reflect the change
