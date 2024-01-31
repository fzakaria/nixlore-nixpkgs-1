From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell-modules: remove version checks for unsupported GHC
Date: Wed, 31 Jan 2024 18:31:48 +0000
Message-ID: <284477.r1854547053@nixpkgs.nixlore.dev>
In-Reply-To: <284477@nixpkgs.nixlore.dev>
References: <284477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284477#pullrequestreview-1854547053
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thank you. This is obviously long overdue and makes the file quite more readable.

The mixing of versionAtLeast ghc.version _ and versionAtLeast _ ghc.version is terrible. So it feels like I probably overlooked something. But I think all changes are correct.

Sadly this causes a set rebuild because of white space changes.

I wonder if we can maybe in a first step do the PR without causing whitespace changes so that we can make sure that the semantic stays stable and then do a second commit/PR which cleans up the whitespace? But maybe that’s overcautious.

Reviewed-by: maralorn <maralorn@users.noreply.github.com>
