From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] configuration for `Cabal` and `Cabal-syntax`
Date: Thu, 25 Jul 2024 21:21:10 +0000
Message-ID: <328757.c2251416821@nixpkgs.nixlore.dev>
In-Reply-To: <328757@nixpkgs.nixlore.dev>
References: <328757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328757#issuecomment-2251416821
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @peterbecich. I don’t think this makes much sense at this point. I’d rather we remove the extra-packages entries for previous versions because I hope they are unnecessary now?
We might need to add something like this when there are new Cabal release without a cabal-install release, but it’s unclear at this point whether we will actually have that problem.

The rest of the cleanup is helpful but not worth a pr. Someone will probably drive-by regenerate that some point soon.
