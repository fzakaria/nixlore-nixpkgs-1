From: "jnsgruk" <jnsgruk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] python312Packages.python-apt: 2.7.6 -> 2.8.0
Date: Wed, 24 Jul 2024 15:25:48 +0000
Message-ID: <329667.c2248300927@nixpkgs.nixlore.dev>
In-Reply-To: <329667@nixpkgs.nixlore.dev>
References: <329667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329667#issuecomment-2248300927
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why does adding setuptools help

It literally fails saying that it can't import `setuptools` at runtime 🙂
```
jon@kara in  ~/code/canonical/zinc-k8s-operator  main
❯ charmcraft pack -v
Traceback (most recent call last):
  File "/nix/store/4sdggp1qc7k4da2y7xvasi9agad79yjg-charmcraft-2.7.0/bin/.charmcraft-wrapped", line 6, in <module>
    from charmcraft.main import main
  File "/nix/store/4sdggp1qc7k4da2y7xvasi9agad79yjg-charmcraft-2.7.0/lib/python3.12/site-packages/charmcraft/main.py", line 36, in <module>
    from charmcraft import __version__, config, env, utils
  File "/nix/store/4sdggp1qc7k4da2y7xvasi9agad79yjg-charmcraft-2.7.0/lib/python3.12/site-packages/charmcraft/config.py", line 77, in <module>
    from charmcraft.env import (
  File "/nix/store/4sdggp1qc7k4da2y7xvasi9agad79yjg-charmcraft-2.7.0/lib/python3.12/site-packages/charmcraft/env.py", line 20, in <module>
    import setuptools.dist
ModuleNotFoundError: No module named 'setuptools'
```
