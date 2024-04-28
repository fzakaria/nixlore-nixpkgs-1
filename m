From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.pymc: 5.10.4 -> 5.13.0
Date: Sun, 28 Apr 2024 20:20:58 +0000
Message-ID: <296665.c2081640876@nixpkgs.nixlore.dev>
In-Reply-To: <296665@nixpkgs.nixlore.dev>
References: <296665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296665#issuecomment-2081640876
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 296665` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- python311Packages.bambi
- python311Packages.bambi.dist
- python312Packages.pytensor
- python312Packages.pytensor.dist

  4 packages built:

- python311Packages.pymc
- python311Packages.pymc.dist
- python311Packages.pytensor
- python311Packages.pytensor.dist

fixes https://hydra.nixos.org/build/257760117

python311Packages.bambi fails in checkPhase which is an improvement over the [current transitive failure](https://hydra.nixos.org/build/257771465), python312Packages.pytensor is [expected to fail](https://hydra.nixos.org/build/257774221) due to tensorflow

LGTM, but still want to see the results from ofborg

@ofborg build python311Packages.pymc python311Packages.pymc.passhtru.tests
