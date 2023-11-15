From: "BatteredBunny" <BatteredBunny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.gekko: init at 1.0.6
Date: Wed, 15 Nov 2023 08:23:41 +0000
Message-ID: <267470.c1812000251@nixpkgs.nixlore.dev>
In-Reply-To: <267470@nixpkgs.nixlore.dev>
References: <267470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267470#issuecomment-1812000251
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your right it seems like it does need it, when i added `pythonImportsCheck` to the package it asked for it. Not sure why i got it working without but probably safest to add it
