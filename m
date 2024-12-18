From: "oynqr" <oynqr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: .NET 6/7 are EOL
Date: Wed, 18 Dec 2024 11:50:00 +0000
Message-ID: <326335.c2551121116@nixpkgs.nixlore.dev>
In-Reply-To: <326335@nixpkgs.nixlore.dev>
References: <326335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326335#issuecomment-2551121116
X-GitHub-Login: oynqr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `space-station-14-launcher` has an upgrade upstream ([space-wizards/SS14.Launcher@ed386b8](https://github.com/space-wizards/SS14.Launcher/commit/ed386b8a40a6a635cce7e1cbe221d697cb8f6d2a)) but hasn't turned into a release yet, should an unstable version of it be made?
> 
> There are no maintainers so I'm unsure if this package should be kept at all unless if someone else picks it up.

`space-station-14-launcher` no longer depends on dotnet 6 since https://github.com/NixOS/nixpkgs/pull/362431 was merged.

On another note, ever since https://github.com/NixOS/nixpkgs/pull/359409, the launcher has been broken for me (the launcher itself starts fine, but it can't launch the game). Since apparently only myself and one other unfortunate soul on the ss14 discord have ran into this, I'd guess the overall usage of this package is low.
