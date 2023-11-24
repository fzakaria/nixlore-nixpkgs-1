From: "boltzmannrain" <boltzmannrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.pthread: mark as broken on darwin
Date: Fri, 24 Nov 2023 16:19:43 +0000
Message-ID: <267288.c1825876680@nixpkgs.nixlore.dev>
In-Reply-To: <267288@nixpkgs.nixlore.dev>
References: <267288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267288#issuecomment-1825876680
X-GitHub-Login: boltzmannrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you're right, there are some dedicated scripts at https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/haskell-modules/HACKING.md#mark-broken-packages
And it will produce commits like 537bedd19e26d88609ea9a72bf12161c651e6407 - so also updating broken.yaml list with reference to specific hydra build

Will close this one as it may be outdated by now
