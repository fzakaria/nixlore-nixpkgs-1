From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.scikit-misc: replace ILP64 libs with LP64
Date: Mon, 20 Nov 2023 16:59:32 +0000
Message-ID: <268698.r1740255244@nixpkgs.nixlore.dev>
In-Reply-To: <268698@nixpkgs.nixlore.dev>
References: <268698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268698#pullrequestreview-1740255244
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 268698` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- python310Packages.rlax
- python310Packages.rlax.dist
- python311Packages.rlax
- python311Packages.rlax.dist

  8 packages failed to build:

- python310Packages.bsuite
- python310Packages.bsuite.dist
- python310Packages.plotnine
- python310Packages.plotnine.dist
- python311Packages.bsuite
- python311Packages.bsuite.dist
- python311Packages.plotnine
- python311Packages.plotnine.dist

  4 packages built:

- python310Packages.scikit-misc
- python310Packages.scikit-misc.dist
- python311Packages.scikit-misc
- python311Packages.scikit-misc.dist
```
python310Packages.scikit-misc.log:Run-time dependency python found: YES 3.10
python310Packages.scikit-misc.log:Run-time dependency blas found: YES 3
python310Packages.scikit-misc.log:Run-time dependency cblas found: YES 3
python310Packages.scikit-misc.log:Run-time dependency lapack found: YES 3
python311Packages.scikit-misc.log:Run-time dependency python found: YES 3.11
python311Packages.scikit-misc.log:Run-time dependency blas found: YES 3
python311Packages.scikit-misc.log:Run-time dependency cblas found: YES 3
python311Packages.scikit-misc.log:Run-time dependency lapack found: YES 3
```
The broken reverse dependencies are also broken without this PR.

Truly amazing work, thanks for the follow up! Just a couple of nits, then this should be good to merge.

The 23.11 branchoff is scheduled at 19:00 UTC (2 hours), but if we miss it it is trivial to retarget the pull to the release branch. :)

Reviewed-by: pbsds <pbsds@users.noreply.github.com>
