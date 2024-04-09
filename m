From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxManualConfig: Use a pure-Nix readConfig
Date: Tue, 09 Apr 2024 16:12:14 +0000
Message-ID: <302802.c2045579674@nixpkgs.nixlore.dev>
In-Reply-To: <302802@nixpkgs.nixlore.dev>
References: <302802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/302802#issuecomment-2045579674
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do handle strings. These are everywhere and it wouldn't work without.

I think `configfile` is supposed to come after patches have been applied and in fact completely override patch options? You just give it a `.config` file instead of extraConfig in the format expected by nixpkgs. At least the old one didn't bother.

You're right about the last point, we should probably just ignore `allowImportFromDerivation` flag altogether, but idk if that would be good, or if we should just delete it altogether.
