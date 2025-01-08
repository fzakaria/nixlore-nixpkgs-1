From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: remove with lib in meta, will be dismembered later
Date: Wed, 08 Jan 2025 18:34:30 +0000
Message-ID: <371665.c2578358364@nixpkgs.nixlore.dev>
In-Reply-To: <371665@nixpkgs.nixlore.dev>
References: <371665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371665#issuecomment-2578358364
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Remove with lib in meta, proactively, in the whole repo, once and for all

What even is the problem?

My impression is that people religiously chase every single `with lib` they encounter even though some have its uses and we still don't have a better language construct.

Because to be clear, writing out `lib.maintainers.x` is just visual noise that I dislike far more than `meta = with lib;`, a usage where the `with` is still pretty constrained.
