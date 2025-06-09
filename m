From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.geopandas: 1.0.1 -> 1.1.0
Date: Mon, 09 Jun 2025 07:55:48 +0000
Message-ID: <413686.c2954989041@nixpkgs.nixlore.dev>
In-Reply-To: <413686@nixpkgs.nixlore.dev>
References: <413686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413686#issuecomment-2954989041
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Geopanda's tests in pandera are broken by this PR
```
FAILED tests/geopandas/test_geopandas.py::test_schema_model[data0-True] - TypeError: __class__ assignment: 'GeoDataFrame' object layout differs from 'DataFrame'
FAILED tests/geopandas/test_geopandas.py::test_schema_from_dataframe[data1-True] - TypeError: __class__ assignment: 'GeoDataFrame' object layout differs from 'DataFrame'
FAILED tests/geopandas/test_geopandas.py::test_schema_no_geometry - TypeError: __class__ assignment: 'GeoDataFrame' object layout differs from 'DataFrame'
```Geopandas version is [pinned](https://github.com/unionai-oss/pandera/blob/47f0b0b97bacb7e94a72b87b314e9ed2daacb89d/requirements.txt#L19) to `< 1.1.0` by upstream.
