From: "tropf" <tropf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inkscape-with-extensions: actually use all extensions by default
Date: Mon, 19 May 2025 08:07:08 +0000
Message-ID: <366537.c2890046384@nixpkgs.nixlore.dev>
In-Reply-To: <366537@nixpkgs.nixlore.dev>
References: <366537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366537#issuecomment-2890046384
X-GitHub-Login: tropf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the inkscape-with-extensions is identical to inkscape and thus pointless without the override

I believe this is what I stumbled over. I strongly believe that `inkscape-with-extension` should yield something different than `inkscape` by default. Especially to enable use with `nix-shell`.

Note: If this would be implemented now, the documentation would have to be updated.
I can prepare a PR for that.

@x123 @Luflosi
As other maintainers of the `inkscape` package, do you have any opinion on this?
`inkscape-with-extensions` by default should have no extensions (currente behavior) or all extensions (proposed behavior).
