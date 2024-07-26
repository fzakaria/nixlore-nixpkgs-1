From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdal: disable flaky tests
Date: Fri, 26 Jul 2024 04:25:46 +0000
Message-ID: <327323.c2251948707@nixpkgs.nixlore.dev>
In-Reply-To: <327323@nixpkgs.nixlore.dev>
References: <327323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327323#issuecomment-2251948707
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In a local `nixpkgs-review` run:
```
=========================== short test summary info ============================
FAILED ogr/ogr_gmlas.py::test_ogr_gmlas_huge_processing_time - AssertionError: assert <osgeo.gdal.Dataset; proxy of <Swig Object of type 'GDALDatasetShadow *' at 0x7fff58379920> > is None
```
