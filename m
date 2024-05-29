From: "jhendersonHDF" <jhendersonHDF@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hdf5: 1.14.3 -> 1.14.4.3
Date: Wed, 29 May 2024 16:33:47 +0000
Message-ID: <309595.c2137830126@nixpkgs.nixlore.dev>
In-Reply-To: <309595@nixpkgs.nixlore.dev>
References: <309595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309595#issuecomment-2137830126
X-GitHub-Login: jhendersonHDF
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > An alternative could be to make the float16 feature optional in HDF5 and turn it off by default.
> 
> Unfortunately, that breaks `python3Packages.h5py`, which is not good.

Hi @markuskowa, it's likely that https://github.com/h5py/h5py/pull/2422 will need to be merged for builds of h5py to work when float16 support is disabled in HDF5.
