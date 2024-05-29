From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hdf5: 1.14.3 -> 1.14.4.3
Date: Wed, 29 May 2024 08:22:14 +0000
Message-ID: <309595.c2136828364@nixpkgs.nixlore.dev>
In-Reply-To: <309595@nixpkgs.nixlore.dev>
References: <309595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309595#issuecomment-2136828364
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > GDAL fix - [OSGeo/gdal#10052](https://github.com/OSGeo/gdal/pull/10052)
> 
> That means you could apply the upstream patch to gdal-3.8.5? If so, should we merge this PR then?

Unfortunately,

1. There is still some review process for this patch
2. And it doesn't work for GDAL 3.8
