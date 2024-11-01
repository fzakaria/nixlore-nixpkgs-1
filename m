From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lolcommits: init at 0.18.0
Date: Fri, 01 Nov 2024 17:43:12 +0000
Message-ID: <352734.c2452307635@nixpkgs.nixlore.dev>
In-Reply-To: <352734@nixpkgs.nixlore.dev>
References: <352734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352734#issuecomment-2452307635
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > mfw `bundix` doesn't output nixfmt-rfc-style compliant nix files...
> 
> This is a general problem with lockfile generators. I think current consensus is to keep these generated files as is, to reduce their file size

Hmm... maybe it would then be worth to let `nixfmt-check` ignore those files then? Surely you can just skip any files named `gemset.nix` very easily or if that's not flexible enough parse a comment that disables format checks
