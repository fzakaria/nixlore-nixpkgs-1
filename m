From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.wandb: 0.18.5 -> 0.19.5
Date: Sun, 02 Feb 2025 14:02:29 +0000
Message-ID: <373808.r2588561452@nixpkgs.nixlore.dev>
In-Reply-To: <373808@nixpkgs.nixlore.dev>
References: <373808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373808#pullrequestreview-2588561452
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not entirely sure that this is working. I'm seeing this:
```
============================= test session starts ==============================
platform darwin -- Python 3.12.8, pytest-8.3.3, pluggy-1.5.0 -- /nix/store/8zc3wcplydp8gsxms24scpzdca438dk5-python3-3.12.8/bin/python3.12
cachedir: .pytest_cache
hypothesis profile 'default' -> database=DirectoryBasedExampleDatabase(PosixPath('/private/tmp/nix-build-python3.12-wandb-0.18.5.drv-0/source/.hypothesis/examples'))
rootdir: /private/tmp/nix-build-python3.12-wandb-0.18.5.drv-0/source
configfile: pyproject.toml
testpaths: tests
plugins: hypothesis-6.112.2, pyfakefs-5.6.0, asyncio-0.23.8, cov-nixpkgs-stub-1.0.0, mock-3.14.0, timeout-2.3.1, xdist-3.6.1, typeguard-4.3.0
asyncio: mode=Mode.AUTO
timeout: 60.0s
timeout method: signal
timeout func_only: False
```
