From: "b-rodrigues" <b-rodrigues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.rpy2: add zstd
Date: Wed, 07 May 2025 06:06:17 +0000
Message-ID: <403646.c2857169035@nixpkgs.nixlore.dev>
In-Reply-To: <403646@nixpkgs.nixlore.dev>
References: <403646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403646#issuecomment-2857169035
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @b-rodrigues The line below is enough to report an upstream bug (I haven't seen it before). Thanks!
> 
> ```
> sage -t --long --warn-long 30.0 --random-seed=191821661734391574338507465572033333578 /nix/store/2rz1qz2q2f1yyyifhch1mrfrrqq26h9k-sage-src-10.6/src/sage/rings/factorint_pari.pyx  # 1 doctest failed
> ```

it seems it’s already being tracked: https://github.com/sagemath/sage/issues/39872
