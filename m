From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/README.md: discourage overrideAttrs within Nixpkgs
Date: Mon, 30 Jun 2025 19:15:28 +0000
Message-ID: <421201.c3020417299@nixpkgs.nixlore.dev>
In-Reply-To: <421201@nixpkgs.nixlore.dev>
References: <421201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421201#issuecomment-3020417299
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As far as accidental breakage goes due to a maintainer not realising that their package is being overridden elsewhere, that's what `nixpkgs-review` is supposed to expose, and a package that doesn't expose its breakage at build time doesn't have enough tests.

That only works for packages with a low rebuild count.
