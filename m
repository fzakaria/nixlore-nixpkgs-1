From: "MaxwellDupre" <MaxwellDupre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.tensorflow-estimator-bin: 2.11.0 -> 2.15.0
Date: Sun, 05 May 2024 10:57:24 +0000
Message-ID: <298882.c2094757460@nixpkgs.nixlore.dev>
In-Reply-To: <298882@nixpkgs.nixlore.dev>
References: <298882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298882#issuecomment-2094757460
X-GitHub-Login: MaxwellDupre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fist step I get:
`nix-store -r /nix/store/prff60y1q8dvm381fgv4aid11v134pb3-python3.11-tensorflow-estimator-2.15.0 \
  --option binary-caches 'https://cache.nixos.org/ https://nix-community.cachix.org/' \
  --option trusted-public-keys '
  nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs=
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  '
warning: ignoring untrusted substituter 'https://nix-community.cachix.org/', you are not a trusted user.
Run `man nix.conf` for more information on the `substituters` configuration option.
don't know how to build these paths:
  /nix/store/prff60y1q8dvm381fgv4aid11v134pb3-python3.11-tensorflow-estimator-2.15.0
error: build of '/nix/store/prff60y1q8dvm381fgv4aid11v134pb3-python3.11-tensorflow-estimator-2.15.0' failed
`

Then
`ls -la /nix/store/prff60y1q8dvm381fgv4aid11v134pb3-python3.11-tensorflow-estimator-2.15.0      
total 2640

dr-xr-xr-x    4 root root      4096 Jan  1  1970 .
drwxrwxr 9 root nixbld 2686976 May  5 11:46 ..
dr-xr-xr-x    3 root root      4096 Jan  1  1970 lib
dr-xr-xr-x    2 root root      4096 Jan  1  1970 nix-support
`
No binaries to run.
