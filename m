From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages: fix `regenerate-hackage-packages.sh`, and `Cabal_3_12_1_0`
Date: Fri, 19 Jul 2024 20:19:46 +0000
Message-ID: <327556.c2240050703@nixpkgs.nixlore.dev>
In-Reply-To: <327556@nixpkgs.nixlore.dev>
References: <327556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327556#issuecomment-2240050703
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Has been addressed, thanks! Note that deviating from Stackage (i.e. deleting constraints in stackage.yaml) is generally not an option.
