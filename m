From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrapFish: use `symlinkJoin` to make wrapper, able to change original derivation of wrapper
Date: Wed, 24 Jul 2024 09:18:04 +0000
Message-ID: <329591.c2247335073@nixpkgs.nixlore.dev>
In-Reply-To: <329591@nixpkgs.nixlore.dev>
References: <329591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329591#issuecomment-2247335073
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> format code with nixfmt-rfc-style

This at least should be a stand alone commit, otherwise it's hard to review.

Some reviewers may prefer to do not format existed code, but waiting for a tree-wide clean up.

> change function wrapFish to overridable fishWrapper

I would prefer `fish` and `fish-unwrapped`
