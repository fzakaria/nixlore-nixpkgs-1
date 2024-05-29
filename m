From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hdf5: 1.14.3 -> 1.14.4.3
Date: Wed, 29 May 2024 16:44:44 +0000
Message-ID: <309595.c2137849680@nixpkgs.nixlore.dev>
In-Reply-To: <309595@nixpkgs.nixlore.dev>
References: <309595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309595#issuecomment-2137849680
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @imincik An alternative could be to make the float16 feature optional in HDF5 and turn it off by default. I assume that this feature targets AI workloads. I could give it a try.

I suggest to wait for fix in GDAL (https://github.com/OSGeo/gdal/pull/10052)
