From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ups: add envvars for interactive use
Date: Wed, 11 Sep 2024 19:14:37 +0000
Message-ID: <341080.c2344511874@nixpkgs.nixlore.dev>
In-Reply-To: <341080@nixpkgs.nixlore.dev>
References: <341080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341080#issuecomment-2344511874
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Sure.
> 
> My thought exactly. 😄
> 
> Out of curiosity, what does "running upsdrvctl interactively" look like?

I'd paste the output, but I'm actually upgrading hardware tonight, so I don't have it readily available.

For example, see "Testing shutdown" from https://networkupstools.org/docs/user-manual.chunked/ar01s06.html. You'd run `upsdrvctl -t shutdown` and it logs what it'll do. Before this PR it would fail, after it succeeds.
