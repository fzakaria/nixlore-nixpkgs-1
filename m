From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waypaper: 1.9 -> 2.1
Date: Mon, 29 Jan 2024 23:02:55 +0000
Message-ID: <282668.c1915727497@nixpkgs.nixlore.dev>
In-Reply-To: <282668@nixpkgs.nixlore.dev>
References: <282668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282668#issuecomment-1915727497
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dependencies are missing:
```
Traceback (most recent call last):
  File "/nix/store/n4vn9zf7jab7x2krmq1gp9z021qywq7q-waypaper-2.1/bin/.waypaper-wrapped", line 6, in <module>
    from waypaper.__main__ import run
  File "/nix/store/n4vn9zf7jab7x2krmq1gp9z021qywq7q-waypaper-2.1/lib/python3.11/site-packages/waypaper/__main__.py", line 7, in <module>
    from waypaper.config import Config
  File "/nix/store/n4vn9zf7jab7x2krmq1gp9z021qywq7q-waypaper-2.1/lib/python3.11/site-packages/waypaper/config.py", line 7, in <module>
    from platformdirs import user_config_path, user_pictures_path, user_cache_path
ModuleNotFoundError: No module named 'platformdirs'
```
