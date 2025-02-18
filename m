From: "MarcelCoding" <MarcelCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.aggregate6: 1.0.12 -> 1.0.14
Date: Tue, 18 Feb 2025 19:02:08 +0000
Message-ID: <383160.c2666665363@nixpkgs.nixlore.dev>
In-Reply-To: <383160@nixpkgs.nixlore.dev>
References: <383160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383160#issuecomment-2666665363
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason `versionCheckHook` doesn ot get executed:
```
python3.12-aggregate6> wrapping `/nix/store/g8qw80fjjx1vvf1mrk3ck6h7aklf05sl-python3.12-aggregate6-1.0.14/bin/aggregate6'...
python3.12-aggregate6> Executing pythonRemoveTestsDir
python3.12-aggregate6> Finished executing pythonRemoveTestsDir
python3.12-aggregate6> Running phase: installCheckPhase
python3.12-aggregate6> no Makefile or custom installCheckPhase, doing nothing
python3.12-aggregate6> Running phase: pythonCatchConflictsPhase
python3.12-aggregate6> Running phase: pythonRemoveBinBytecodePhase
python3.12-aggregate6> Running phase: pythonImportsCheckPhase
python3.12-aggregate6> Executing pythonImportsCheckPhase
python3.12-aggregate6> Check whether the following modules can be imported: aggregate6
python3.12-aggregate6> Running phase: pytestCheckPhase
python3.12-aggregate6> Executing pytestCheckPhase
python3.12-aggregate6> pytest flags: -m pytest
python3.12-aggregate6> ============================= test session starts ==============================
python3.12-aggregate6> platform linux -- Python 3.12.8, pytest-8.3.4, pluggy-1.5.0
python3.12-aggregate6> rootdir: /build/source
python3.12-aggregate6> collected 15 items
python3.12-aggregate6>
python3.12-aggregate6> tests/test_regression.py ...............                                 [100%]
python3.12-aggregate6>
python3.12-aggregate6> ============================== 15 passed in 0.07s ==============================
python3.12-aggregate6> Finished executing pytestCheckPhase
python3.12-aggregate6> Running phase: pytestcachePhase
python3.12-aggregate6> Running phase: pytestRemoveBytecodePhase
```
