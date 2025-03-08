From: "sellout" <sellout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages: Stackage LTS 22 -> 23; ghc: 9.6.6 -> 9.8.4
Date: Sat, 08 Mar 2025 18:53:07 +0000
Message-ID: <371032.c2708444374@nixpkgs.nixlore.dev>
In-Reply-To: <371032@nixpkgs.nixlore.dev>
References: <371032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371032#issuecomment-2708444374
X-GitHub-Login: sellout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I published new releases of my packages (yaya-hedgehog 0.3.0.4 and yaya-unsafe 0.4.1.3) to Hackage, which should solve the failures here.

Is there a way for me to test that those changes will work with the Nix packageset without waiting for them to propagate to Stackage & this branch?
