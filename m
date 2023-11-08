From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-modules/generic-builder.nix: work around libc++abi issue
Date: Wed, 08 Nov 2023 14:41:49 +0000
Message-ID: <266172.c1802025440@nixpkgs.nixlore.dev>
In-Reply-To: <266172@nixpkgs.nixlore.dev>
References: <266172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266172#issuecomment-1802025440
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pinging @toonn for awareness since he’s working on the cc-wrapper changes.

@cdepillabout I went ahead and squashed the commits as requested.

I skimmed the list of problematic dependencies in the Nix Tools report for the latest staging-next evaluation. The other Haskell issues don’t appear to be related to this one. It doesn’t seem not worth the mass rebuilds to use a more general fix.
