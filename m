From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.dask: 2024.6.0 -> 2024.6.2
Date: Mon, 24 Jun 2024 21:07:33 +0000
Message-ID: <321175.c2187404055@nixpkgs.nixlore.dev>
In-Reply-To: <321175@nixpkgs.nixlore.dev>
References: <321175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321175#issuecomment-2187404055
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This causes `dask-expr` to fail on master.
The hash for the source of `dask-expr` seems to be wrong:
```
error: hash mismatch in fixed-output derivation '/nix/store/ldjw9r9yh73p47qvbzyzzniwadhyfzsc-source.drv':
         specified: sha256-ON2Fyyq5fa0TgS28v6FAbR6MpI1k8EOS8HWchfZyT+g=
            got:    sha256-rmyZjtbUGwqgPWN2H/RmjJ7StMr/7ZrHjz3YRn9VHRk=
```
