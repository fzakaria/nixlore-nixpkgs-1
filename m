From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.xarray: 2024.07.0 -> 2024.09.0
Date: Mon, 14 Oct 2024 11:28:20 +0000
Message-ID: <347355.c2410931048@nixpkgs.nixlore.dev>
In-Reply-To: <347355@nixpkgs.nixlore.dev>
References: <347355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347355#issuecomment-2410931048
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From a simple bash script:

 - python311Packages.cartopy succeeds on hydra: false
 - python311Packages.dask-ml succeeds on hydra: true
 - python311Packages.labelbox succeeds on hydra: false
 - python311Packages.pymc succeeds on hydra: false
 - python312Packages.cartopy succeeds on hydra: false
 - python312Packages.dask-ml succeeds on hydra: true
 - python312Packages.labelbox succeeds on hydra: false
 - python312Packages.opensfm succeeds on hydra: false
 - python312Packages.wrf-python succeeds on hydra: false

dask-ml was false positive. Merging.
