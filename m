From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nanobind: 2.6.1 -> 2.7.0
Date: Wed, 23 Apr 2025 13:12:20 +0000
Message-ID: <400523.c2824259305@nixpkgs.nixlore.dev>
In-Reply-To: <400523@nixpkgs.nixlore.dev>
References: <400523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400523#issuecomment-2824259305
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pyopencl` now segfaults in `checkPhase`:
```
============================= test session starts ==============================
platform linux -- Python 3.12.9, pytest-8.3.5, pluggy-1.5.0
rootdir: /build/source
configfile: pyproject.toml
collecting ... ^Mcollected 307 items

test/test_algorithm.py /nix/store/lbw329diypjdljmc229l9h6zd51drp2v-pytest-check-hook/nix-support/setup-hook: line 23:   500 Illegal instruction     (core dumped) /nix/store/fqm9bqqlmaqqr02qbalm1bazp810qfiw-python3-3.12.9/bin/p
```
