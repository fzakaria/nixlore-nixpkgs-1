From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] haskellPackages.gogol{,*}: unbreak
Date: Tue, 31 Dec 2024 16:09:04 +0000
Message-ID: <368578.c2566563027@nixpkgs.nixlore.dev>
In-Reply-To: <368578@nixpkgs.nixlore.dev>
References: <368578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368578#issuecomment-2566563027
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This override business is very unfortunate. Is there an explanation why there are no hackage releases? Can we please nudge upstream to do them? Maybe we can also add an assert that this override can be removed when a new release happens?

Besides that I don’t see any problems with this PR. Thank you for the contribution.
