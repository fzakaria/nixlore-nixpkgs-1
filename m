From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtiff: Add ZSTD support
Date: Wed, 15 May 2024 21:57:11 +0000
Message-ID: <311979.c2113520027@nixpkgs.nixlore.dev>
In-Reply-To: <311979@nixpkgs.nixlore.dev>
References: <311979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311979#issuecomment-2113520027
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The integration is at least validated by gdal. In its tests (adding -vv to the pytest flags), we get:
> 
> ```
> before:
> gcore/tiff_read.py::test_tiff_read_zstd SKIPPED (GTiff creation option
> ZSTD not supported in this build)                                        [ 49%]
> 
> after:
> gcore/tiff_read.py::test_tiff_read_zstd PASSED                           [ 49%]
> ```

Oh, in that case, don't worry about it. Thanks for checking!
