From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgcli: 4.0.1 -> 4.1.0
Date: Wed, 19 Jun 2024 09:45:42 +0000
Message-ID: <319650.c2178238213@nixpkgs.nixlore.dev>
In-Reply-To: <319650@nixpkgs.nixlore.dev>
References: <319650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319650#issuecomment-2178238213
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On startup I got
```
$ pgcli 
Traceback (most recent call last):
  File "/nix/store/6nlpak4sdc7hrsnwhssg65hfkkd61mpa-python3.11-pgcli-4.1.0/bin/.pgcli-wrapped", line 6, in <module>
    from pgcli.main import cli
  File "/nix/store/hb3w0xhsji3q6rv64yvg0m4wmrfhcsyn-python3.12-pgcli-4.1.0/lib/python3.12/site-packages/pgcli/main.py", line 2, in <module>
    from pgspecial.namedqueries import NamedQueries
  File "/nix/store/w2i5qp0mlvi0flkfr4vl0q1yksg13dd4-python3.12-pgspecial-2.1.2/lib/python3.12/site-packages/pgspecial/__init__.py", line 12, in <module>
    from . import dbcommands, iocommands
  File "/nix/store/w2i5qp0mlvi0flkfr4vl0q1yksg13dd4-python3.12-pgspecial-2.1.2/lib/python3.12/site-packages/pgspecial/dbcommands.py", line 7, in <module>
    from psycopg.sql import SQL
  File "/nix/store/a5w36hn9fnvwfbhh2p4xjs1iqpkqcala-python3.12-psycopg-3.1.17/lib/python3.12/site-packages/psycopg/__init__.py", line 9, in <module>
    from . import pq  # noqa: F401 import early to stabilize side effects
    ^^^^^^^^^^^^^^^^
  File "/nix/store/a5w36hn9fnvwfbhh2p4xjs1iqpkqcala-python3.12-psycopg-3.1.17/lib/python3.12/site-packages/psycopg/pq/__init__.py", line 114, in <module>
    import_from_libpq()
  File "/nix/store/a5w36hn9fnvwfbhh2p4xjs1iqpkqcala-python3.12-psycopg-3.1.17/lib/python3.12/site-packages/psycopg/pq/__init__.py", line 94, in import_from_libpq
    __impl__ = module.__impl__
               ^^^^^^^^^^^^^^^
AttributeError: module 'psycopg_c.pq' has no attribute '__impl__'
```
