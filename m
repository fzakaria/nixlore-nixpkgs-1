From: "FKouhai" <FKouhai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: statping-ng
Date: Mon, 06 Jan 2025 18:05:21 +0000
Message-ID: <364364.c2573637623@nixpkgs.nixlore.dev>
In-Reply-To: <364364@nixpkgs.nixlore.dev>
References: <364364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/364364#issuecomment-2573637623
X-GitHub-Login: FKouhai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is going a bit over my head, now the builder is failing with the following error message
```(bash)
error: builder for '/nix/store/kav5wa5pyaysgzn4jvp4km59n2vhl6xl-statping-ng-v0.91.0-yarn-offline-cache.drv' failed to produce output path for output 'out' at '/nix/store/kav5wa5pyaysgzn4jvp4km59n2vhl6xl-statping-ng-v0.91.0-yarn-offline-cache.drv.chroot/root/nix/store/bw442xp9yfi8ph5pyh9vjqzas8c3h1cf-statping-ng-v0.91.0-yarn-offline-cache'
error: 1 dependencies of derivation '/nix/store/1ii1j0gxaqkicnwqpsqs41i5h0d269f0-statping-ng-v0.91.0.drv' failed to build
```
Im not sure why its failing to build the error log leaves me a bit clueless on why its failing
