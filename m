From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cewler: init at 1.2.0
Date: Fri, 09 Aug 2024 16:03:34 +0000
Message-ID: <326221.c2278276058@nixpkgs.nixlore.dev>
In-Reply-To: <326221@nixpkgs.nixlore.dev>
References: <326221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326221#issuecomment-2278276058
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seeing a hash mismatch on this package on x86_64-linux:

```
error: hash mismatch in fixed-output derivation '/nix/store/x0xg4ilhycz0q8n2a9x9sl5jj4s9z7w7-source.drv':
        likely URL: https://github.com/roys/cewler/archive/v1.2.0.tar.gz
         specified: sha256-nlF+B7Z1GRo3ZrGhG58c0vLcJAW+PvXT2tfFoyElw7w=
            got:    sha256-lVI3p6YMugQ3yKHFNxISmUY7XZMuX/TXvVUoZfIeJog=
error: 1 dependencies of derivation '/nix/store/hpklh7kl3ic4lj7v7bxl8kpxgp5j74wd-cewler-1.2.0.drv' failed to build
```
