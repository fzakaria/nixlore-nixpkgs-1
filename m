From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] pkgs/top-level/release-outpaths-parallel.nix 5x faster eval checks
Date: Tue, 28 Nov 2023 03:02:44 +0000
Message-ID: <269403.c1828992285@nixpkgs.nixlore.dev>
In-Reply-To: <269403@nixpkgs.nixlore.dev>
References: <269403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269403#issuecomment-1828992285
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Conceptually this PR works similarly to how [nix-eval-jobs](https://github.com/nix-community/nix-eval-jobs) works, just implemented as a pile of shell/nix instead of using the evaluator directly.
I think it's better to make ofborg use nix-eval-jobs.

cc https://github.com/NixOS/ofborg/issues/440
