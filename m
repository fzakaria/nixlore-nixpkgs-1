From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-24.05] top-level/aliases: Clean up outdated Nix aliases
Date: Wed, 19 Jun 2024 04:28:32 +0000
Message-ID: <320879.c2177660356@nixpkgs.nixlore.dev>
In-Reply-To: <320879@nixpkgs.nixlore.dev>
References: <320879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320879#issuecomment-2177660356
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We are only removing aliases to `throw`. Well, I guess this could trip up code that expects `nix_2_6`  attribute to exist but does not use it for anything (or `tryEval`s it).
