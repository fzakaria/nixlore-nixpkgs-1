From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.loguru: speed-up tests phase
Date: Fri, 14 Jun 2024 08:39:56 +0000
Message-ID: <317334.c2167543933@nixpkgs.nixlore.dev>
In-Reply-To: <317334@nixpkgs.nixlore.dev>
References: <317334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317334#issuecomment-2167543933
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: builder for '/nix/store/x90ihyksfsh0prakm3gx20kksr7fnv40-python3.11-python-utils-3.8.2.drv' failed with exit code 1;
       last 10 log lines:
       >             pass
       >
       > >       assert i == result
       > E       assert 1 == 2
       >
       > _python_utils_tests/test_time.py:84: AssertionError
       > =========================== short test summary info ============================
       > FAILED _python_utils_tests/test_time.py::test_timeout_generator[0.01-0.006-0.5-0.01-count-2] - assert 1 == 2
       > ========================= 1 failed, 33 passed in 4.08s =========================
```
Weird test failling, seems to not be related with loguru logging
