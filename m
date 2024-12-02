From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pandera: init at 0.20.4
Date: Mon, 02 Dec 2024 17:27:27 +0000
Message-ID: <354391.c2512229135@nixpkgs.nixlore.dev>
In-Reply-To: <354391@nixpkgs.nixlore.dev>
References: <354391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354391#issuecomment-2512229135
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Tests fail on Darwin
> 
> ```
> =========================== short test summary info ============================
> FAILED tests/geopandas/test_engine.py::test_engine_geometry_coerce_crs[data_container0] - pyproj.exceptions.ProjError: Error creating Transformer from CRS.: (Interna...
> FAILED tests/geopandas/test_engine.py::test_engine_geometry_coerce_crs[data_container1] - pyproj.exceptions.ProjError: Error creating Transformer from CRS.: (Interna...
> FAILED tests/geopandas/test_engine.py::test_engine_geometry_coerce_crs[data_container2] - pyproj.exceptions.ProjError: Error creating Transformer from CRS.: (Interna...
> FAILED tests/geopandas/test_engine.py::test_engine_geometry_coerce_crs[data_container3] - pyproj.exceptions.ProjError: Error creating Transformer from CRS.: (Interna...
> FAILED tests/geopandas/test_geopandas.py::test_schema_dtype_crs_with_coerce[gdf_args2-False] - pandera.errors.SchemaError: Error while coercing 'geometry' to type geometr...
> = 5 failed, 3058 passed, 40 skipped, 6 xfailed, 6896 warnings in 152.70s (0:02:32) =
> ```
> 
> Please fix or disable these tests, if the error is not major.

Thanks, disabled the tests [on Darwin, with more or less useful explanation].
