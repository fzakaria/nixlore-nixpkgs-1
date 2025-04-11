From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages: Stackage LTS 22 -> 23; ghc: 9.6.6 -> 9.8.4
Date: Fri, 11 Apr 2025 14:25:47 +0000
Message-ID: <371032.c2797072754@nixpkgs.nixlore.dev>
In-Reply-To: <371032@nixpkgs.nixlore.dev>
References: <371032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371032#issuecomment-2797072754
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @wolfgangwalther https://hydra.nixos.org/build/294586814

Thanks for the heads-up. That's the static build against PG17 and related to my change in 2ec5fbd5f232a1fd35527ed59911a483e6a0a3c0. This is expected to break on this branch right now and is fixed on staging in 9f3bea8dca5d7133f23adc76544e9c2555ea8277. Assuming we do merge into staging, this will be fixed after merge.
