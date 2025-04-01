From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ormsgpack: init at 1.9.1
Date: Tue, 01 Apr 2025 21:57:34 +0000
Message-ID: <395287.c2770777671@nixpkgs.nixlore.dev>
In-Reply-To: <395287@nixpkgs.nixlore.dev>
References: <395287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395287#issuecomment-2770777671
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it normal for `pyinstaller` directory to be present in the derivation output?
```
result
├── lib
│   └── python3.11
│       └── site-packages
│           ├── ormsgpack
│           │   ├── __init__.py
│           │   ├── __init__.pyi
│           │   ├── ormsgpack.cpython-311-x86_64-linux-gnu.so
│           │   ├── __pycache__
│           │   │   ├── __init__.cpython-311.opt-1.pyc
│           │   │   └── __init__.cpython-311.pyc
│           │   ├── _pyinstaller
│           │   │   ├── hook-ormsgpack.py
│           │   │   ├── __init__.py
│           │   │   └── __pycache__
│           │   │       ├── hook-ormsgpack.cpython-311.opt-1.pyc
│           │   │       ├── hook-ormsgpack.cpython-311.pyc
│           │   │       ├── __init__.cpython-311.opt-1.pyc
│           │   │       └── __init__.cpython-311.pyc
│           │   └── py.typed
│           └── ormsgpack-1.9.1.dist-info
│               ├── entry_points.txt
│               ├── licenses
│               │   ├── LICENSE-APACHE
│               │   └── LICENSE-MIT
│               ├── METADATA
│               ├── RECORD
│               └── WHEEL
└── nix-support
    └── propagated-build-inputs

```
