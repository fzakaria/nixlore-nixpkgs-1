From: "ferrine" <ferrine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.pymc: 5.10.4 -> 5.13.0
Date: Tue, 16 Apr 2024 08:57:26 +0000
Message-ID: <296665.c2058586522@nixpkgs.nixlore.dev>
In-Reply-To: <296665@nixpkgs.nixlore.dev>
References: <296665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296665#issuecomment-2058586522
X-GitHub-Login: ferrine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so far there are the following issues with upgrade
```
warning: Git tree '/home/ferres/nixpkgs' is dirty
error: builder for '/nix/store/c26dzd7y9xd687s7q12zfkrin387lyj9-python3.11-pymc-5.13.1.drv' failed with exit code 1;
       last 10 log lines:
       >   File "<frozen importlib._bootstrap>", line 1204, in _gcd_import
       >   File "<frozen importlib._bootstrap>", line 1176, in _find_and_load
       >   File "<frozen importlib._bootstrap>", line 1126, in _find_and_load_unlocked
       >   File "<frozen importlib._bootstrap>", line 241, in _call_with_frames_removed
       >   File "<frozen importlib._bootstrap>", line 1204, in _gcd_import
       >   File "<frozen importlib._bootstrap>", line 1176, in _find_and_load
       >   File "<frozen importlib._bootstrap>", line 1140, in _find_and_load_unlocked
       > ModuleNotFoundError: No module named 'setuptools'
       >
       > ERROR Backend 'setuptools.build_meta:__legacy__' is not available.
       For full logs, run 'nix log /nix/store/c26dzd7y9xd687s7q12zfkrin387lyj9-python3.11-pymc-5.13.1.drv'.
```
UPD Resolved
