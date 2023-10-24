From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.fiona: 1.9.4.post1 -> 1.9.5
Date: Tue, 24 Oct 2023 17:17:49 +0000
Message-ID: <262886.c1777682763@nixpkgs.nixlore.dev>
In-Reply-To: <262886@nixpkgs.nixlore.dev>
References: <262886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262886#issuecomment-1777682763
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @GaetanLepage , would you please extract change of source for Fiona package to separate commit ? Sorry for bothering with this, but I think that change of source (especially when changing from Pypi) is quite important change which shouldn't be lost between some other changes. Thank you.

I am not sure to get what you mean.
In the `fiona` commit, I did the following:

1. Update dependencies:
  a. `cython` -> `cython_3`
  b. +`oldest-supported-numpy`
2. Remove now useless `postPatch` section
3. Update the package version:
  a. `version`: `1.9.4.post1` -> `1.9.5`
  b. Change the `hash` accordingly
4. `format = "pyproject"` -> `pyproject = true` (now recommended)

You want me to split those 4 sub-changes ?
If so, how would you cut it ?
