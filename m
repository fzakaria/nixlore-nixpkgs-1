From: "suhr" <suhr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: aiosql has no adapters
Date: Sat, 16 Dec 2023 03:28:54 +0000
Message-ID: <274600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/274600
X-GitHub-Login: suhr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

aiosql has [a lot of adapters](https://github.com/nackjicholson/aiosql/tree/main/aiosql/adapters), but the derivation has none.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install aiosql

### Expected behavior
There should be adapters in aiosql.

### Additional context
```
$ fd . /nix/store/k4n58v1mf8h9vj6fbq3mg6jyjysvpq21-python3.11-aiosql-9.0/
/nix/store/k4n58v1mf8h9vj6fbq3mg6jyjysvpq21-python3.11-aiosql-9.0/lib/
/nix/store/k4n58v1mf8h9vj6fbq3mg6jyjysvpq21-python3.11-aiosql-9.0/lib/python3.11/
/nix/store/k4n58v1mf8h9vj6fbq3mg6jyjysvpq21-python3.11-aiosql-9.0/lib/python3.11/site-packages/
/nix/store/k4n58v1mf8h9vj6fbq3mg6jyjysvpq21-python3.11-aiosql-9.0/lib/python3.11/site-packages/aiosql/
/nix/store/k4n58v1mf8h9vj6fbq3mg6jyjysvpq21-python3.11-aiosql-9.0/lib/python3.11/site-packages/aiosql/__init__.py
/nix/store/k4n58v1mf8h9vj6fbq3mg6jyjysvpq21-python3.11-aiosql-9.0/lib/python3.11/site-packages/aiosql/__pycache__/
/nix/store/k4n58v1mf8h9vj6fbq3mg6jyjysvpq21-python3.11-aiosql-9.0/lib/python3.11/site-packages/aiosql/__pycache__/__init__.cpython-311.opt-1.pyc
/nix/store/k4n58v1mf8h9vj6fbq3mg6jyjysvpq21-python3.11-aiosql-9.0/lib/python3.11/site-packages/aiosql/__pycache__/__init__.cpython-311.pyc
/nix/store/k4n58v1mf8h9vj6fbq3mg6jyjysvpq21-python3.11-aiosql-9.0/lib/python3.11/site-packages/aiosql/__pycache__/aiosql.cpython-311.opt-1.pyc
/nix/store/k4n58v1mf8h9vj6fbq3mg6jyjysvpq21-python3.11-aiosql-9.0/lib/python3.11/site-packages/aiosql/__pycache__/aiosql.cpython-311.pyc
/nix/store/k4n58v1mf8h9vj6fbq3mg6jyjysvpq21-python3.11-aiosql-9.0/lib/python3.11/site-packages/aiosql/__pycache__/queries.cpython-311.opt-1.pyc
/nix/store/k4n58v1mf8h9vj6fbq3mg6jyjysvpq21-python3.11-aiosql-9.0/lib/python3.11/site-packages/aiosql/__pycache__/queries.cpython-311.pyc
/nix/store/k4n58v1mf8h9vj6fbq3mg6jyjysvpq21-python3.11-aiosql-9.0/lib/python3.11/site-packages/aiosql/__pycache__/query_loader.cpython-311.opt-1.pyc
/nix/store/k4n58v1mf8h9vj6fbq3mg6jyjysvpq21-python3.11-aiosql-9.0/lib/python3.11/site-packages/aiosql/__pycache__/query_loader.cpython-311.pyc
/nix/store/k4n58v1mf8h9vj6fbq3mg6jyjysvpq21-python3.11-aiosql-9.0/lib/python3.11/site-packages/aiosql/__pycache__/types.cpython-311.opt-1.pyc
/nix/store/k4n58v1mf8h9vj6fbq3mg6jyjysvpq21-python3.11-aiosql-9.0/lib/python3.11/site-packages/aiosql/__pycache__/types.cpython-311.pyc
/nix/store/k4n58v1mf8h9vj6fbq3mg6jyjysvpq21-python3.11-aiosql-9.0/lib/python3.11/site-packages/aiosql/__pycache__/utils.cpython-311.opt-1.pyc
/nix/store/k4n58v1mf8h9vj6fbq3mg6jyjysvpq21-python3.11-aiosql-9.0/lib/python3.11/site-packages/aiosql/__pycache__/utils.cpython-311.pyc
/nix/store/k4n58v1mf8h9vj6fbq3mg6jyjysvpq21-python3.11-aiosql-9.0/lib/python3.11/site-packages/aiosql/aiosql.py
/nix/store/k4n58v1mf8h9vj6fbq3mg6jyjysvpq21-python3.11-aiosql-9.0/lib/python3.11/site-packages/aiosql/py.typed
/nix/store/k4n58v1mf8h9vj6fbq3mg6jyjysvpq21-python3.11-aiosql-9.0/lib/python3.11/site-packages/aiosql/queries.py
/nix/store/k4n58v1mf8h9vj6fbq3mg6jyjysvpq21-python3.11-aiosql-9.0/lib/python3.11/site-packages/aiosql/query_loader.py
/nix/store/k4n58v1mf8h9vj6fbq3mg6jyjysvpq21-python3.11-aiosql-9.0/lib/python3.11/site-packages/aiosql/types.py
/nix/store/k4n58v1mf8h9vj6fbq3mg6jyjysvpq21-python3.11-aiosql-9.0/lib/python3.11/site-packages/aiosql/utils.py
/nix/store/k4n58v1mf8h9vj6fbq3mg6jyjysvpq21-python3.11-aiosql-9.0/lib/python3.11/site-packages/aiosql-9.0.dist-info/
/nix/store/k4n58v1mf8h9vj6fbq3mg6jyjysvpq21-python3.11-aiosql-9.0/lib/python3.11/site-packages/aiosql-9.0.dist-info/LICENSE
/nix/store/k4n58v1mf8h9vj6fbq3mg6jyjysvpq21-python3.11-aiosql-9.0/lib/python3.11/site-packages/aiosql-9.0.dist-info/METADATA
/nix/store/k4n58v1mf8h9vj6fbq3mg6jyjysvpq21-python3.11-aiosql-9.0/lib/python3.11/site-packages/aiosql-9.0.dist-info/RECORD
/nix/store/k4n58v1mf8h9vj6fbq3mg6jyjysvpq21-python3.11-aiosql-9.0/lib/python3.11/site-packages/aiosql-9.0.dist-info/WHEEL
/nix/store/k4n58v1mf8h9vj6fbq3mg6jyjysvpq21-python3.11-aiosql-9.0/lib/python3.11/site-packages/aiosql-9.0.dist-info/top_level.txt
/nix/store/k4n58v1mf8h9vj6fbq3mg6jyjysvpq21-python3.11-aiosql-9.0/nix-support/
/nix/store/k4n58v1mf8h9vj6fbq3mg6jyjysvpq21-python3.11-aiosql-9.0/nix-support/propagated-build-inputs
```
### Notify maintainers

@kaction

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.4, NixOS, 24.05 (Uakari), 24.05.20231204.2c7f3c0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.19.2`
 - channels(root): `"nixos"`
 - channels(suhr): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/274600
