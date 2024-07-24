From: "Zh40Le1ZOOB" <Zh40Le1ZOOB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrapFish: use `symlinkJoin` to make wrapper, able to change original derivation of wrapper
Date: Wed, 24 Jul 2024 11:53:07 +0000
Message-ID: <329591.c2247717394@nixpkgs.nixlore.dev>
In-Reply-To: <329591@nixpkgs.nixlore.dev>
References: <329591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329591#issuecomment-2247717394
X-GitHub-Login: Zh40Le1ZOOB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > format code with nixfmt-rfc-style
> 
> This at least should be a stand alone commit, otherwise it's hard to review.
> 
> Some reviewers may prefer to do not format existed code, but waiting for a tree-wide clean up.

Done.

> > change function wrapFish to overridable fishWrapper
> 
> I would prefer `fish` and `fish-unwrapped`

The fish dose not need a wrapper, it's not like other packages that uses wrapper in derivation. The wrapper is only used to specify some environments for fish, so I don't think it's a good idea to rename fish to fish-unwrapped.
