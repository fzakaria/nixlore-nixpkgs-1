From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/96] haskellPackages: update stackage and hackage
Date: Wed, 27 Dec 2023 08:18:32 +0000
Message-ID: <272097.c1870061581@nixpkgs.nixlore.dev>
In-Reply-To: <272097@nixpkgs.nixlore.dev>
References: <272097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272097#issuecomment-1870061581
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a question about unbreaking haskell packages which are listed in `broken.yaml`.

In our PR targeting `haskell-updates`, should we remove the affected packages from `broken.yaml` and `transitive-broken.yaml` (then regenerate files), or should we add an `unmarkBroken` override (the `unmarkBroken` can be removed immediately prior to merging `haskell-updates` → `master`) ?
