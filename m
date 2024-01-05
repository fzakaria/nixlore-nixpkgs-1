From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bytecode-viewer: init at 2.12
Date: Fri, 05 Jan 2024 21:15:10 +0000
Message-ID: <278498.c1879264243@nixpkgs.nixlore.dev>
In-Reply-To: <278498@nixpkgs.nixlore.dev>
References: <278498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278498#issuecomment-1879264243
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 278498` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- bytecode-viewer

Hmm… `bytecode-viewer.fetchedMavenDeps` also gives me the same issue that OfBorg is hitting:
```
error: hash mismatch in fixed-output derivation '/nix/store/r201x4sg8q2g6al9w0srnbx9v807vwgc-bytecode-viewer-2.12-maven-deps.drv':
         specified: sha256-gmERhg7SJACJk2L/l8fF1LkG7q4WAJOJA8qnHMV5Ubc=
            got:    sha256-mBTYQuybcFIm1KXYDXAk0+m5qEtmRQT7s/XsS50cV8s=
```
