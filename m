From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages: fix `regenerate-hackage-packages.sh`, and `Cabal_3_12_1_0`
Date: Thu, 18 Jul 2024 13:54:55 +0000
Message-ID: <327556.c2236594124@nixpkgs.nixlore.dev>
In-Reply-To: <327556@nixpkgs.nixlore.dev>
References: <327556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327556#issuecomment-2236594124
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is, that that script does not work if there are to heinous eval errors. (Not sure which are a problem and which aren’t. :D )
