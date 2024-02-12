From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postgresql: allow specifying multiple databases in ensureDBOwnership
Date: Mon, 12 Feb 2024 20:19:59 +0000
Message-ID: <287788.c1939508420@nixpkgs.nixlore.dev>
In-Reply-To: <287788@nixpkgs.nixlore.dev>
References: <287788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287788#issuecomment-1939508420
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I still don't think we should expand the features that pretend to be declarative, but in fact aren't.
Instead I'd prefer to see a solution as described in https://github.com/NixOS/nixpkgs/issues/206467 / https://github.com/NixOS/nixpkgs/pull/252071 instead of another ad-hoc mechanism like this.

:-1: from me.
