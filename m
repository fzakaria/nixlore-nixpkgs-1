From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] kicad: 7.0.10 -> 8.0.1
Date: Tue, 27 Feb 2024 03:48:38 +0000
Message-ID: <291134.c1965736551@nixpkgs.nixlore.dev>
In-Reply-To: <291134@nixpkgs.nixlore.dev>
References: <291134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291134#issuecomment-1965736551
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

good question, i don't believe it emits such indications
i suppose that's in part to avoid spamming people

one thing you can do is run this script once in a while
`nix-shell maintainers/scripts/update.nix --argstr maintainer jfly`
i don't think that's nearly as extensive as what the bot does
it does seem to get everything you maintain minus kikit/solidpython
