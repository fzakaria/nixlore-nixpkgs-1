From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux: allow building with ld.lld (for LTO)
Date: Fri, 22 Nov 2024 09:22:36 +0000
Message-ID: <344665.c2493298886@nixpkgs.nixlore.dev>
In-Reply-To: <344665@nixpkgs.nixlore.dev>
References: <344665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344665#issuecomment-2493298886
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you think it's ready? It looks fine to me with a squash.

I've rebased this and squashed the ld wrapper fixup. The other commits are reasonably self-sufficient. In case there are issues with 7ccb461e6f4243688418a573b4182516203339a2, it could also be reverted individually without breaking functionality.

I'm going to give this another nixpkgs-review round.
