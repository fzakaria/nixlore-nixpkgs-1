From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [python-updates] major updates 2025-03-03
Date: Tue, 22 Jul 2025 05:25:31 +0000
Message-ID: <386892.c3101103631@nixpkgs.nixlore.dev>
In-Reply-To: <386892@nixpkgs.nixlore.dev>
References: <386892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386892#issuecomment-3101103631
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says 98d5fce8e029a9a6bebad80a2113cf0cb7d07c5b `python313Packages.sphinx: 8.1.3 -> 8.2.3` broke `ablog` as: https://hydra.nixos.org/build/302510551

```
FAILED src/ablog/tests/test_build.py::test_feed - assert 0 == 2
```
