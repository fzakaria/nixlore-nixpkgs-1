From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: aiosql has no adapters
Date: Tue, 19 Dec 2023 03:58:25 +0000
Message-ID: <274600.c1862077981@nixpkgs.nixlore.dev>
In-Reply-To: <274600@nixpkgs.nixlore.dev>
References: <274600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/274600#issuecomment-1862077981
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep, it does:

```
>>= git log -n1 --format=%H|cat                                                                                                                                  
e25424390351cf15a51475218b12f663e15ecef1

>>= find $(nix-build -A python3.pkgs.aiosql.out) |grep adapters                                                                                                
/nix/store/gy7rk1s47lmas9jd558gsqb9svkikdlr-python3.11-aiosql-9.1/lib/python3.11/site-packages/aiosql/adapters
/nix/store/gy7rk1s47lmas9jd558gsqb9svkikdlr-python3.11-aiosql-9.1/lib/python3.11/site-packages/aiosql/adapters/__init__.py
/nix/store/gy7rk1s47lmas9jd558gsqb9svkikdlr-python3.11-aiosql-9.1/lib/python3.11/site-packages/aiosql/adapters/pg8000.py
/nix/store/gy7rk1s47lmas9jd558gsqb9svkikdlr-python3.11-aiosql-9.1/lib/python3.11/site-packages/aiosql/adapters/pyformat.py
/nix/store/gy7rk1s47lmas9jd558gsqb9svkikdlr-python3.11-aiosql-9.1/lib/python3.11/site-packages/aiosql/adapters/generic.py
/nix/store/gy7rk1s47lmas9jd558gsqb9svkikdlr-python3.11-aiosql-9.1/lib/python3.11/site-packages/aiosql/adapters/__pycache__
/nix/store/gy7rk1s47lmas9jd558gsqb9svkikdlr-python3.11-aiosql-9.1/lib/python3.11/site-packages/aiosql/adapters/__pycache__/pg8000.cpython-311.opt-1.pyc
/nix/store/gy7rk1s47lmas9jd558gsqb9svkikdlr-python3.11-aiosql-9.1/lib/python3.11/site-packages/aiosql/adapters/__pycache__/sqlite3.cpython-311.pyc
/nix/store/gy7rk1s47lmas9jd558gsqb9svkikdlr-python3.11-aiosql-9.1/lib/python3.11/site-packages/aiosql/adapters/__pycache__/asyncpg.cpython-311.pyc
/nix/store/gy7rk1s47lmas9jd558gsqb9svkikdlr-python3.11-aiosql-9.1/lib/python3.11/site-packages/aiosql/adapters/__pycache__/generic.cpython-311.opt-1.pyc
/nix/store/gy7rk1s47lmas9jd558gsqb9svkikdlr-python3.11-aiosql-9.1/lib/python3.11/site-packages/aiosql/adapters/__pycache__/aiosqlite.cpython-311.opt-1.pyc
/nix/store/gy7rk1s47lmas9jd558gsqb9svkikdlr-python3.11-aiosql-9.1/lib/python3.11/site-packages/aiosql/adapters/__pycache__/mysql.cpython-311.pyc
/nix/store/gy7rk1s47lmas9jd558gsqb9svkikdlr-python3.11-aiosql-9.1/lib/python3.11/site-packages/aiosql/adapters/__pycache__/aiosqlite.cpython-311.pyc
/nix/store/gy7rk1s47lmas9jd558gsqb9svkikdlr-python3.11-aiosql-9.1/lib/python3.11/site-packages/aiosql/adapters/__pycache__/__init__.cpython-311.pyc
/nix/store/gy7rk1s47lmas9jd558gsqb9svkikdlr-python3.11-aiosql-9.1/lib/python3.11/site-packages/aiosql/adapters/__pycache__/mysql.cpython-311.opt-1.pyc
/nix/store/gy7rk1s47lmas9jd558gsqb9svkikdlr-python3.11-aiosql-9.1/lib/python3.11/site-packages/aiosql/adapters/__pycache__/__init__.cpython-311.opt-1.pyc
/nix/store/gy7rk1s47lmas9jd558gsqb9svkikdlr-python3.11-aiosql-9.1/lib/python3.11/site-packages/aiosql/adapters/__pycache__/pyformat.cpython-311.pyc
/nix/store/gy7rk1s47lmas9jd558gsqb9svkikdlr-python3.11-aiosql-9.1/lib/python3.11/site-packages/aiosql/adapters/__pycache__/sqlite3.cpython-311.opt-1.pyc
/nix/store/gy7rk1s47lmas9jd558gsqb9svkikdlr-python3.11-aiosql-9.1/lib/python3.11/site-packages/aiosql/adapters/__pycache__/generic.cpython-311.pyc
/nix/store/gy7rk1s47lmas9jd558gsqb9svkikdlr-python3.11-aiosql-9.1/lib/python3.11/site-packages/aiosql/adapters/__pycache__/pyformat.cpython-311.opt-1.pyc
/nix/store/gy7rk1s47lmas9jd558gsqb9svkikdlr-python3.11-aiosql-9.1/lib/python3.11/site-packages/aiosql/adapters/__pycache__/pg8000.cpython-311.pyc
/nix/store/gy7rk1s47lmas9jd558gsqb9svkikdlr-python3.11-aiosql-9.1/lib/python3.11/site-packages/aiosql/adapters/__pycache__/duckdb.cpython-311.pyc
/nix/store/gy7rk1s47lmas9jd558gsqb9svkikdlr-python3.11-aiosql-9.1/lib/python3.11/site-packages/aiosql/adapters/__pycache__/duckdb.cpython-311.opt-1.pyc
/nix/store/gy7rk1s47lmas9jd558gsqb9svkikdlr-python3.11-aiosql-9.1/lib/python3.11/site-packages/aiosql/adapters/__pycache__/asyncpg.cpython-311.opt-1.pyc
/nix/store/gy7rk1s47lmas9jd558gsqb9svkikdlr-python3.11-aiosql-9.1/lib/python3.11/site-packages/aiosql/adapters/duckdb.py
/nix/store/gy7rk1s47lmas9jd558gsqb9svkikdlr-python3.11-aiosql-9.1/lib/python3.11/site-packages/aiosql/adapters/sqlite3.py
/nix/store/gy7rk1s47lmas9jd558gsqb9svkikdlr-python3.11-aiosql-9.1/lib/python3.11/site-packages/aiosql/adapters/mysql.py
/nix/store/gy7rk1s47lmas9jd558gsqb9svkikdlr-python3.11-aiosql-9.1/lib/python3.11/site-packages/aiosql/adapters/aiosqlite.py
/nix/store/gy7rk1s47lmas9jd558gsqb9svkikdlr-python3.11-aiosql-9.1/lib/python3.11/site-packages/aiosql/adapters/asyncpg.py
```

I don't have permissions to close the bug.
