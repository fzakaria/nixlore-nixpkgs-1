From: "jvmncs" <jvmncs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] keymapp: 1.3.6 -> 1.3.7; add darwin platform
Date: Thu, 29 May 2025 14:25:41 +0000
Message-ID: <402237.c2919575403@nixpkgs.nixlore.dev>
In-Reply-To: <402237@nixpkgs.nixlore.dev>
References: <402237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402237#issuecomment-2919575403
X-GitHub-Login: jvmncs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, got this error this morning when adding `keymapp` to my aarch64-darwin host's `home.packages`on `nixos-unstable`:
```
error: hash mismatch in fixed-output derivation '/nix/store/6qpsrizphq86aysnvi36jqaiylrljm9b-keymapp-latest.dmg.drv':
         specified: sha256-H6xRau7pWuSF5Aa6lblwi/Lg5KxC+HM3rtUMjX+hEE8=
            got:    sha256-sn8IkSV8AEqm8z/TiS1399hITBC9lnSSjQn/k0xWl6I=
```
