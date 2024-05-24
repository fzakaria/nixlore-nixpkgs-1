From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hdf5: 1.14.3 -> 1.14.4.3
Date: Fri, 24 May 2024 06:44:47 +0000
Message-ID: <309595.c2128699673@nixpkgs.nixlore.dev>
In-Reply-To: <309595@nixpkgs.nixlore.dev>
References: <309595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309595#issuecomment-2128699673
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ℹ️ [HDF5 14.4.3](https://github.com/HDFGroup/hdf5/releases/tag/hdf5_1.14.4.3) was recently released. Would you be okay with updating this PR accordingly, @markuskowa?

Fixes a problem with h5py, and fixes CVEs: https://github.com/HDFGroup/hdf5/releases

I am running nixpkgs-review currently. Will push when finished.

@imincik does not resolve the gdal build failure though.
