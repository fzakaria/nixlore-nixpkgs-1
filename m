From: "schuelermine" <schuelermine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hatch fails to run tests in empty project created with hatch new
Date: Sat, 24 Aug 2024 23:22:36 +0000
Message-ID: <337123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/337123
X-GitHub-Login: schuelermine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The nixpkgs version of `hatch` fails to build a project created with `hatch new`.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix shell nixpkgs#hatch`
2. `hatch new hatch-test-project`
3. `cd hatch-test-project`
4. `hatch test`

### Expected behavior
The following expected behavior was seen on Ubuntu 24.04.
```none
ubuntu@shining-hound:~$ hatch new hatch-test-project
hatch-test-project
├── src
│   └── hatch_test_project
│       ├── __about__.py
│       └── __init__.py
├── tests
│   └── __init__.py
├── LICENSE.txt
├── README.md
└── pyproject.toml
ubuntu@shining-hound:~$ cd hatch-test-project
ubuntu@shining-hound:~/hatch-test-project$ hatch test
====================== test session starts =======================
platform linux -- Python 3.12.3, pytest-8.3.2, pluggy-1.5.0
rootdir: /home/ubuntu/hatch-test-project
configfile: pyproject.toml
plugins: rerunfailures-14.0, mock-3.14.0, xdist-3.6.1
collected 0 items                                                

===================== no tests ran in 0.01s ======================
```
### Notify maintainers

@onny

### Metadata
- system: `"x86_64-linux"`
- host os: `Linux 6.10.2, NixOS, 24.11 (Vicuna), 24.11.20240821.c374d94`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.18.5`
- channels(root): `"nixos"`
- nixpkgs: `/nix/store/j8pbrsb3nybdap3hhg9kw0ffqd4rlbx6-source`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/337123
