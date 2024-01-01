From: "KAction" <KAction@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3.pkgs.pysqlite3: init at 0.5.2
Date: Mon, 01 Jan 2024 18:40:46 +0000
Message-ID: <278003.c1873433914@nixpkgs.nixlore.dev>
In-Reply-To: <278003@nixpkgs.nixlore.dev>
References: <278003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278003#issuecomment-1873433914
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[nix-shell:~/.cache/nixpkgs-review/pr-278003-2/nixpkgs]$ nix-build -A python3.pkgs.pysqlite3
/nix/store/3zr7vy8q4k177axrizlmpi4scspvr39k-python3.11-pysqlite3-0.5.2
[nix-shell:~/.cache/nixpkgs-review/pr-278003-2/nixpkgs]$ tree /nix/store/3zr7vy8q4k177axrizlmpi4scspvr39k-python3.11-pysqlite3-0.5.2
/nix/store/3zr7vy8q4k177axrizlmpi4scspvr39k-python3.11-pysqlite3-0.5.2
├── lib
│   └── python3.11
│       └── site-packages
│           ├── pysqlite3
│           │   ├── __init__.py
│           │   ├── __pycache__
│           │   │   ├── __init__.cpython-311.opt-1.pyc
│           │   │   ├── __init__.cpython-311.pyc
│           │   │   ├── dbapi2.cpython-311.opt-1.pyc
│           │   │   └── dbapi2.cpython-311.pyc
│           │   ├── _sqlite3.cpython-311-x86_64-linux-gnu.so
│           │   └── dbapi2.py
│           └── pysqlite3-0.5.2.dist-info
│               ├── LICENSE
│               ├── METADATA
│               ├── RECORD
│               ├── WHEEL
│               └── top_level.txt
└── nix-support
    └── propagated-build-inputs

7 directories, 13 files
```

So far, so good.

```
Python 3.11.6 (main, Oct  2 2023, 13:45:54) [GCC 12.3.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import pysqlite3
```

Okay, yes, it works. Well, imports.
