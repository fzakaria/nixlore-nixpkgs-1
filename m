From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] komikku: 1.47.0 -> 1.48.1
Date: Sat, 15 Jun 2024 15:34:56 +0000
Message-ID: <319640.c2169921733@nixpkgs.nixlore.dev>
In-Reply-To: <319640@nixpkgs.nixlore.dev>
References: <319640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319640#issuecomment-2169921733
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

on startup
```
.cache/nixpkgs-review/pr-319640 via ❄️  IMPURE (review-shell) 
➜ komikku 
Error: An unhandled exception occurs
Traceback (most recent call last):
  File "/nix/store/ayscjvlwkpnyaq0i4nvpg00xncqhnwhy-komikku-1.48.1/bin/.komikku-wrapped", line 89, in <module>
    from komikku.application import Application
  File "/nix/store/ayscjvlwkpnyaq0i4nvpg00xncqhnwhy-komikku-1.48.1/lib/python3.11/site-packages/komikku/application.py", line 24, in <module>
    from komikku.card import CardPage
  File "/nix/store/ayscjvlwkpnyaq0i4nvpg00xncqhnwhy-komikku-1.48.1/lib/python3.11/site-packages/komikku/card/__init__.py", line 13, in <module>
    from komikku.card.categories_list import CategoriesList
  File "/nix/store/ayscjvlwkpnyaq0i4nvpg00xncqhnwhy-komikku-1.48.1/lib/python3.11/site-packages/komikku/card/categories_list.py", line 9, in <module>
    from komikku.models import create_db_connection
  File "/nix/store/ayscjvlwkpnyaq0i4nvpg00xncqhnwhy-komikku-1.48.1/lib/python3.11/site-packages/komikku/models/__init__.py", line 7, in <module>
    from .database import backup_db
  File "/nix/store/ayscjvlwkpnyaq0i4nvpg00xncqhnwhy-komikku-1.48.1/lib/python3.11/site-packages/komikku/models/database/__init__.py", line 15, in <module>
    from komikku.utils import get_cached_data_dir
  File "/nix/store/ayscjvlwkpnyaq0i4nvpg00xncqhnwhy-komikku-1.48.1/lib/python3.11/site-packages/komikku/utils.py", line 17, in <module>
    import pillow_heif
ModuleNotFoundError: No module named 'pillow_heif'
```
