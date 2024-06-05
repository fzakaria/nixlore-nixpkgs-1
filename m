From: "luftmensch-luftmensch" <luftmensch-luftmensch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake-lint: init at 1.4.3
Date: Wed, 05 Jun 2024 13:31:35 +0000
Message-ID: <317455.c2149941528@nixpkgs.nixlore.dev>
In-Reply-To: <317455@nixpkgs.nixlore.dev>
References: <317455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317455#issuecomment-2149941528
X-GitHub-Login: luftmensch-luftmensch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
> nix build .#cmake-lint
> tree result/
 result
├──  bin
│  ├──  .cmakelint-wrapped
│  └──  cmakelint
├──  lib
│  └──  python3.11
│     └──  site-packages
│        ├──  cmakelint
│        │  ├──  __pycache__
│        │  │  ├──  __init__.cpython-311.opt-1.pyc
│        │  │  ├──  __init__.cpython-311.pyc
│        │  │  ├──  __version__.cpython-311.opt-1.pyc
│        │  │  ├──  __version__.cpython-311.pyc
│        │  │  ├──  main.cpython-311.opt-1.pyc
│        │  │  └──  main.cpython-311.pyc
│        │  ├──  __init__.py
│        │  ├──  __version__.py
│        │  └──  main.py
│        └──  cmakelint-1.4.3.dist-info
│           ├──  entry_points.txt
│           ├──  LICENSE
│           ├──  METADATA
│           ├──  RECORD
│           ├──  top_level.txt
│           └──  WHEEL
└──  nix-support
   └──  propagated-build-inputs
```

Tested also with some samples provided by the cmake-lint repository under `samples/` directory
