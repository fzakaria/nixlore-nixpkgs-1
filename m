From: "shivaraj-bh" <shivaraj-bh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/41] [Backport release-24.05] Update open-webui to 0.3.12
Date: Wed, 07 Aug 2024 10:40:17 +0000
Message-ID: <332915.c2273166261@nixpkgs.nixlore.dev>
In-Reply-To: <332915@nixpkgs.nixlore.dev>
References: <332915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332915#issuecomment-2273166261
X-GitHub-Login: shivaraj-bh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> Result of `nixpkgs-review pr 332915` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)
>
> 62 packages marked as broken and skipped:
> 2 packages blacklisted:
> 12 packages failed to build:
> 291 packages built:

  12 packages failed to build:

- python311Packages.cartopy
- python311Packages.cartopy.dist
- python312Packages.cartopy
- python312Packages.cartopy.dist
- python312Packages.opensfm
- python312Packages.opensfm.dist
- python312Packages.pvextractor
- python312Packages.pvextractor.dist
- python312Packages.spectral-cube
- python312Packages.spectral-cube.dist
- python312Packages.wrf-python
- python312Packages.wrf-python.dist

Note: The packages failing above also fail on `release-24.05` and are not introduced as part of this PR.
