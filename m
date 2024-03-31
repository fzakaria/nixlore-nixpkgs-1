From: "slotThe" <slotThe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.optparse-applicative-cmdline-util: unbreak
Date: Sun, 31 Mar 2024 20:07:06 +0000
Message-ID: <297239.c2028892500@nixpkgs.nixlore.dev>
In-Reply-To: <297239@nixpkgs.nixlore.dev>
References: <297239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297239#issuecomment-2028892500
X-GitHub-Login: slotThe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With #296524 merged, I now get

``` console
$ nix-build ./ -A haskellPackages.optparse-applicative-cmdline-util
/nix/store/n99d0is8izs3l50ckb2srfbq8rgjnz97-optparse-applicative-cmdline-util-0.2.1
```
