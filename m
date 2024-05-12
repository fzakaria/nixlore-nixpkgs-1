From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ssh-mitm:_3.0.2_=E2=86=92_4.1.1?=
Date: Sun, 12 May 2024 05:40:01 +0000
Message-ID: <308093.c2106127166@nixpkgs.nixlore.dev>
In-Reply-To: <308093@nixpkgs.nixlore.dev>
References: <308093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308093#issuecomment-2106127166
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still ran into this error :
```python
Traceback (most recent call last):
  File "/nix/store/m936y5z7zfkmyj2y65v2bbh1fjhrmgf0-ssh-mitm-4.1.1/bin/.ssh-mitm-wrapped", line 6, in <module>
    from sshmitm.cli import main
  File "/nix/store/m936y5z7zfkmyj2y65v2bbh1fjhrmgf0-ssh-mitm-4.1.1/lib/python3.11/site-packages/sshmitm/cli.py", line 46, in <module>
    from sshmitm.moduleparser import ModuleParser
  File "/nix/store/m936y5z7zfkmyj2y65v2bbh1fjhrmgf0-ssh-mitm-4.1.1/lib/python3.11/site-packages/sshmitm/moduleparser.py", line 39, in <module>
    import pkg_resources
ModuleNotFoundError: No module named 'pkg_resources'
```
