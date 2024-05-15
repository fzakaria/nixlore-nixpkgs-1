From: "phijor" <phijor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cornelis: init at 2024-04-08
Date: Wed, 15 May 2024 15:16:11 +0000
Message-ID: <304335.c2112832115@nixpkgs.nixlore.dev>
In-Reply-To: <304335@nixpkgs.nixlore.dev>
References: <304335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304335#issuecomment-2112832115
X-GitHub-Login: phijor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebased this on `master` after #307204 got merged. Of course the version of `cornelis` imported from Hackage is broken; 8be493adf288df9878a9c0396ccb0b317003e318 attempts to work around the problem (which has been reported at isovector/cornelis#150).

465ae2d5992534eeac1d90cda289271ab81c97b8 still includes some custom packaging for the top-level package: it sets some `meta` data and minimizes derivation size.
