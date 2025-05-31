From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix `beautifulsoup` error in `regenerate-hackage-packages.sh` on `haskell-updates` branch
Date: Sat, 31 May 2025 20:04:55 +0000
Message-ID: <412733.c2925679734@nixpkgs.nixlore.dev>
In-Reply-To: <412733@nixpkgs.nixlore.dev>
References: <412733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412733#issuecomment-2925679734
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can just merge staging-next into haskell-updates, no need to cherry pick.

Right now haskell-updates won't see any activity anyway until staging-next reaches master.
