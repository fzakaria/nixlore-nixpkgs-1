From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bottles: 51.15 -> 51.17
Date: Tue, 17 Dec 2024 21:13:50 +0000
Message-ID: <365397.c2549643505@nixpkgs.nixlore.dev>
In-Reply-To: <365397@nixpkgs.nixlore.dev>
References: <365397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365397#issuecomment-2549643505
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting runtime error
```bash
./results/bottles-x86_64-linux/bin/bottles
15:10:23 (ERROR) Unable to load libGLX_nvidia.so.0
15:10:23 (WARNING) Unable to locate libGLX_nvidia
Traceback (most recent call last):
  File "/nix/store/0gwjhnf3gm8xs2s0x6wgv7cdk6ia017k-bottles-unwrapped-51.17/bin/.bottles-wrapped", line 50, in <module>
    from bottles.frontend import main
  File "/nix/store/0gwjhnf3gm8xs2s0x6wgv7cdk6ia017k-bottles-unwrapped-51.17/share/bottles/bottles/frontend/main.py", line 36, in <module>
    from bottles.frontend.windows.main_window import MainWindow
  File "/nix/store/0gwjhnf3gm8xs2s0x6wgv7cdk6ia017k-bottles-unwrapped-51.17/share/bottles/bottles/frontend/windows/main_window.py", line 30, in <module>
    from bottles.backend.managers.manager import Manager
  File "/nix/store/0gwjhnf3gm8xs2s0x6wgv7cdk6ia017k-bottles-unwrapped-51.17/share/bottles/bottles/backend/managers/manager.py", line 50, in <module>
    from bottles.backend.managers.versioning import VersioningManager
  File "/nix/store/0gwjhnf3gm8xs2s0x6wgv7cdk6ia017k-bottles-unwrapped-51.17/share/bottles/bottles/backend/managers/versioning.py", line 30, in <module>
    from fvs.repo import FVSRepo
  File "/nix/store/zhim5nin2lim9gh7asy80300dpiilj81-python3.12-fvs-0.3.4/lib/python3.12/site-packages/fvs/repo.py", line 3, in <module>
    import orjson
  File "/nix/store/3bqp2mgc0jvd37maavr7w8kv6kzj6880-python3.12-orjson-3.10.7/lib/python3.12/site-packages/orjson/__init__.py", line 3, in <module>
    from .orjson import *
ModuleNotFoundError: No module named 'orjson.orjson'
```
