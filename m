From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: .NET 6/7 are EOL
Date: Fri, 20 Dec 2024 13:13:16 +0000
Message-ID: <326335.c2556979894@nixpkgs.nixlore.dev>
In-Reply-To: <326335@nixpkgs.nixlore.dev>
References: <326335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326335#issuecomment-2556979894
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seems like it does not,which is fine, but I still do not understand why it did not generate warnings for me for more than a week and started to do so again today.

It used to, before we merged a change that made usage of packages from .NET 6 and 7 generate insecure warnings.
So for a short while that "solved" the warnings (but shouldn't have, which is why we made that change).

This was done in https://github.com/NixOS/nixpkgs/pull/363439
