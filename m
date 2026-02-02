From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcovr: 8.4 -> 8.9
Date: Mon, 02 Feb 2026 23:16:07 +0000
Message-ID: <485804.c3837762192@nixpkgs.nixlore.dev>
In-Reply-To: <485804@nixpkgs.nixlore.dev>
References: <485804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485804#issuecomment-3837762192
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260202231607.-YhH8P8aSpSeKLt6PG929Ye2RhHKYN8kD7JSTvXPTqc@z>

Hmm still have unittests failure :/
```
=========== 141 passed, 35 skipped, 21 warnings, 132 errors in 5.69s ===========
```

```
[gw16] linux -- Python 3.13.11 /nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/bin/python3.13
file /build/source/tests/txt/test_txt.py, line 136
  @pytest.mark.skipif(
      SKIP_TEST,
      reason="Format is independent of OS and we do not want to have separate data for Windows and Darwin.",
  )
  @pytest.mark.txt
  def test_report_covered_branches(gcovr_test_exec: "GcovrTestExec") -> None:
file /build/source/tests/conftest.py, line 1035
  @pytest.fixture(scope="function")
  def gcovr_test_exec(  # type: ignore[no-untyped-def]
E       fixture 'check' not found
>       available fixtures: cache, capfd, capfdbinary, caplog, capsys, capsysbinary, capteesys, doctest_namespace, gcovr_test_exec, monkeypatch, pytestconfig, record_property, record_testsuite_property, record_xml_attribute, recwarn, testrun_uid, tmp_path, tmp_path_factory, tmpdir, tmpdir_factory, worker_id
>       use 'pytest --fixtures [testpath]' for help on them.

/build/source/tests/conftest.py:1035
```
