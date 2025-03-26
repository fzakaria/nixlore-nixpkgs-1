From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nlopt: fix build, python3Packages.nlopt: init, nlopt: 2.7.1 -> 2.10.0
Date: Wed, 26 Mar 2025 16:02:30 +0000
Message-ID: <392544.c2754945903@nixpkgs.nixlore.dev>
In-Reply-To: <392544@nixpkgs.nixlore.dev>
References: <392544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392544#issuecomment-2754945903
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The above nixpkgs-review for nlopt v2.7.1 matches expectations:
- `haskellPackages.hmatrix-nlopt` (and thereby `haskellPackages.hmatrix-nlopt.doc`, `haskellPackages.nlopt-haskell(.doc)`): [logs](https://cache.nixos.org/log/687niaz5s306yqkpmmrznd5bdrxwplrf-nlopt-haskell-0.1.3.0.drv)
- `openturns` (and thereby `python{312, 313}Packages.openturns`): [logs](https://cache.nixos.org/log/rgghbjv2sah3m09q1z4wns1nw7292819-hmat-oss-1.10.0.drv)
- `sageWithDoc`: [logs](https://cache.nixos.org/log/6s555yvka3i1xjhxzs5p97qwakgfqari-sagedoc-10.5.drv)
- `shogun` (and thereby `shogun.{dev, doc}`): [logs](https://cache.nixos.org/log/xrkmqk6xvwav4mr0y65ypdycl6i2i85s-shogun-6.1.4.drv)
