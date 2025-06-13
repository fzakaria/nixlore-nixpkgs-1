From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] duckdb: 1.2.2 -> 1.3.2
Date: Fri, 13 Jun 2025 18:27:47 +0000
Message-ID: <409698.c2971217719@nixpkgs.nixlore.dev>
In-Reply-To: <409698@nixpkgs.nixlore.dev>
References: <409698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409698#issuecomment-2971217719
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

UPDATE: The following test errors are not due to your changes. Fixed in #416520

> =========================== short test summary info ============================
> FAILED duckdb_engine/tests/test_basic.py::test_get_columns - sqlalchemy.exc.NoSuchTableError: t1
> FAILED duckdb_engine/tests/test_basic.py::test_get_foreign_keys - sqlalchemy.exc.NoSuchTableError: "daffy duck"."quack quack".t1
> FAILED duckdb_engine/tests/test_basic.py::test_get_check_constraints - NotImplementedError
> FAILED duckdb_engine/tests/test_basic.py::test_get_unique_constraints - sqlalchemy.exc.NoSuchTableError: "daffy duck"."quack quack".t1~~
