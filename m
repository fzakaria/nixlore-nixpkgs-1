From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustPlatform.maturinBuildHook: preserve existing buildPhase
Date: Thu, 05 Dec 2024 06:16:27 +0000
Message-ID: <349068.r2480572649@nixpkgs.nixlore.dev>
In-Reply-To: <349068@nixpkgs.nixlore.dev>
References: <349068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349068#pullrequestreview-2480572649
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Build for python3Packages.cryptography breaks
```
Traceback (most recent call last):
  File "/nix/store/0xhx8c69s82819wx8jw0ddbd2ad83s0s-python3.12-pyproject-hooks-1.2.0/lib/python3.12/site-packages/pyproject_hooks/_impl.py", line 402, in _call_hook
    raise BackendUnavailable(
pyproject_hooks._impl.BackendUnavailable: Cannot import 'maturin'

ERROR Backend 'maturin' is not available.
error: builder for '/nix/store/5c1b7jsmmm396k92zih1bnrkl5z3cj79-python3.12-cryptography-43.0.1.drv' failed with exit code 1;
```
