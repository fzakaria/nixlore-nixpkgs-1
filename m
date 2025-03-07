From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] haskellPackages: Stackage LTS 22 -> 23; ghc: 9.6.6 -> 9.8.4
Date: Fri, 07 Mar 2025 12:49:15 +0000
Message-ID: <371032.c2706379619@nixpkgs.nixlore.dev>
In-Reply-To: <371032@nixpkgs.nixlore.dev>
References: <371032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371032#issuecomment-2706379619
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mpscholten This branch still has significant regressions you can find out about the usual ways (including packages maintained by you, by the way). For this reason we do not deem this sufficient quality to be merged into master at the moment – it'll be merged when it's done. Upgrading the compiler and stackage versions is always a lot of work, so this it'll naturally take more time than normal iterations. This has been exacerbated in the present case by a lack of maintainer bandwidth.
