From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: paperless-ngx is not runnable
Date: Thu, 02 Jan 2025 13:26:54 +0000
Message-ID: <370233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/370233
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

If you try to run the programme in the terminal, the programme crashes due to a python error.

## Steps To Reproduce

Steps to reproduce the behavior:

1. type in the terminal `paperless-ngx` and press enter

## Expected behavior

That the programme is executed.

## Screenshots

## Additional context
```nu
Traceback (most recent call last):
  File "/nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/python3.12/pathlib.py", line 1311, in mkdir
    os.mkdir(self, mode)
FileNotFoundError: [Errno 2] No such file or directory: '/nix/store/v48hl2xqyjlprjsibajfdzqjq7k4ny59-paperless-ngx-2.13.5/lib/paperless-ngx/data/log'

During handling of the above exception, another exception occurred:

Traceback (most recent call last):
  File "/nix/store/v48hl2xqyjlprjsibajfdzqjq7k4ny59-paperless-ngx-2.13.5/lib/paperless-ngx/src/manage.py", line 10, in <module>
    execute_from_command_line(sys.argv)
  File "/nix/store/mzmf622zxh4hbxm8wyy3xv0j2xg364yd-python3.12-django-5.1.4/lib/python3.12/site-packages/django/core/management/__init__.py", line 442, in execute_from_command_line
    utility.execute()
  File "/nix/store/mzmf622zxh4hbxm8wyy3xv0j2xg364yd-python3.12-django-5.1.4/lib/python3.12/site-packages/django/core/management/__init__.py", line 382, in execute
    settings.INSTALLED_APPS
  File "/nix/store/mzmf622zxh4hbxm8wyy3xv0j2xg364yd-python3.12-django-5.1.4/lib/python3.12/site-packages/django/conf/__init__.py", line 81, in __getattr__
    self._setup(name)
  File "/nix/store/mzmf622zxh4hbxm8wyy3xv0j2xg364yd-python3.12-django-5.1.4/lib/python3.12/site-packages/django/conf/__init__.py", line 68, in _setup
    self._wrapped = Settings(settings_module)
                    ^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/mzmf622zxh4hbxm8wyy3xv0j2xg364yd-python3.12-django-5.1.4/lib/python3.12/site-packages/django/conf/__init__.py", line 166, in __init__
    mod = importlib.import_module(self.SETTINGS_MODULE)
          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/python3.12/importlib/__init__.py", line 90, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "<frozen importlib._bootstrap>", line 1387, in _gcd_import
  File "<frozen importlib._bootstrap>", line 1360, in _find_and_load
  File "<frozen importlib._bootstrap>", line 1331, in _find_and_load_unlocked
  File "<frozen importlib._bootstrap>", line 935, in _load_unlocked
  File "<frozen importlib._bootstrap_external>", line 999, in exec_module
  File "<frozen importlib._bootstrap>", line 488, in _call_with_frames_removed
  File "/nix/store/v48hl2xqyjlprjsibajfdzqjq7k4ny59-paperless-ngx-2.13.5/lib/paperless-ngx/src/paperless/settings.py", line 735, in <module>
    LOGGING_DIR.mkdir(parents=True, exist_ok=True)
  File "/nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/python3.12/pathlib.py", line 1315, in mkdir
    self.parent.mkdir(parents=True, exist_ok=True)
  File "/nix/store/c9m6yd8fg1flz2j5r4bif1ib5j20a0cy-python3-3.12.8/lib/python3.12/pathlib.py", line 1311, in mkdir
    os.mkdir(self, mode)
OSError: [Errno 30] Read-only file system: '/nix/store/v48hl2xqyjlprjsibajfdzqjq7k4ny59-paperless-ngx-2.13.5/lib/paperless-ngx/data'
```
## Metadata
```nu

 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.12-valve7, NixOS, 25.05 (Warbler), 25.05.20241229.88195a9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"nixos, unstable"`
 - nixpkgs: `/nix/store/8vz84mqgnm1gz5yk7hgnnb5gir5hjxas-source`
```
## Notify maintainers

@leona
@SuperSandro2000
@erikarvstedt
---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/370233
