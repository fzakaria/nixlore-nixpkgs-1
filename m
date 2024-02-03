From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell-modules: remove version checks for unsupported GHC
Date: Sat, 03 Feb 2024 10:45:28 +0000
Message-ID: <284477.r1860991224@nixpkgs.nixlore.dev>
In-Reply-To: <284477@nixpkgs.nixlore.dev>
References: <284477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/284477#pullrequestreview-1860991224
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Great, I confirmed that this is a no-op for the outputs. Because of the whitespace changes we will postpone the merge until the next time we have a full set rebuild and bunch that together.

Reviewed-by: maralorn <maralorn@users.noreply.github.com>
