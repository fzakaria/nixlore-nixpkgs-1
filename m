From: "b-m-f" <b-m-f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.mat2: disable failing test
Date: Wed, 16 Oct 2024 15:26:58 +0000
Message-ID: <348419.c2417171769@nixpkgs.nixlore.dev>
In-Reply-To: <348419@nixpkgs.nixlore.dev>
References: <348419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348419#issuecomment-2417171769
X-GitHub-Login: b-m-f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just hit this error as well

```
       last 10 log lines:
       >     zout.extractall(path=tmp_dir)
       >
       > tests/test_libmat2.py::TestCleaningArchives::test_tarxz
       >   /build/source/tests/test_libmat2.py:794: DeprecationWarning: Python 3.14 will, by default, filter extracted tar archives and reject files or modify their metadata. Use the filter argument to control this behavior.
       >     zout.extractall(path=tmp_dir)
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > =========================== short test summary info ============================
       > FAILED tests/test_lightweight_cleaning.py::TestLightWeightCleaning::test_all - libmat2.pdf.cairo.MemoryError: out of memory
       > ========== 1 failed, 119 passed, 1 deselected, 70 warnings in 32.84s ===========

```
