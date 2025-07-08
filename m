From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] python3Packages.xonsh: 0.19.4 -> 0.19.9
Date: Tue, 08 Jul 2025 09:31:03 +0000
Message-ID: <421860.c3048099836@nixpkgs.nixlore.dev>
In-Reply-To: <421860@nixpkgs.nixlore.dev>
References: <421860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421860#issuecomment-3048099836
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 421860`
Commit: `532ef10bf8ae219601a70e42220ca4a43fe6f391`

---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- python312Packages.xonsh
- python312Packages.xonsh.dist
- python313Packages.xonsh
- python313Packages.xonsh.dist
- xonsh

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- python312Packages.xonsh
- python312Packages.xonsh.dist
- python313Packages.xonsh
- python313Packages.xonsh.dist
- xonsh

---
### `x86_64-darwin`

  :x: 5 packages failed to build:

- python312Packages.xonsh
- python312Packages.xonsh.dist
- python313Packages.xonsh
- python313Packages.xonsh.dist
- xonsh

---
### `aarch64-darwin`

  :white_check_mark: 5 packages built:

- python312Packages.xonsh
- python312Packages.xonsh.dist
- python313Packages.xonsh
- python313Packages.xonsh.dist
- xonsh

---

Error logs: `x86_64-darwin`

python312Packages.xonsh
<pre>  /private/tmp/nix-build-python3.12-xonsh-0.19.9.drv-1/source/tests/test_integrations.py:1471: PytestUnknownMarkWarning: Unknown pytest.mark.flaky - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.flaky(reruns=3, reruns_delay=1)

tests/test_integrations.py:1491
  /private/tmp/nix-build-python3.12-xonsh-0.19.9.drv-1/source/tests/test_integrations.py:1491: PytestUnknownMarkWarning: Unknown pytest.mark.flaky - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.flaky(reruns=3, reruns_delay=1)

tests/test_tools.py::test_is_tok_color_dict[val1-False]
tests/test_tools.py::test_is_tok_color_dict[val2-False]
  /private/tmp/nix-build-python3.12-xonsh-0.19.9.drv-1/source/tests/test_tools.py:2048: RuntimeWarning: "1" is not a valid Token.
    assert is_tok_color_dict(val) == exp

tests/test_tools.py::test_is_tok_color_dict[val3-False]
  /private/tmp/nix-build-python3.12-xonsh-0.19.9.drv-1/source/tests/test_tools.py:2048: RuntimeWarning: "{Token.Literal.String: '123'}" contains an invalid style.
    assert is_tok_color_dict(val) == exp

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_integrations.py::test_on_postcommand_waiting - subprocess.TimeoutExpired: Command '['/nix/store/p35l6xh1vwz2lq3bcm77yk9bwi...
= 1 failed, 4871 passed, 67 skipped, 172 deselected, 17 xfailed, 18 warnings in 223.20s (0:03:43) =</pre>

python313Packages.xonsh
<pre>
tests/test_integrations.py:1491
  /private/tmp/nix-build-python3.13-xonsh-0.19.9.drv-1/source/tests/test_integrations.py:1491: PytestUnknownMarkWarning: Unknown pytest.mark.flaky - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.flaky(reruns=3, reruns_delay=1)

tests/test_tools.py::test_is_tok_color_dict[val1-False]
tests/test_tools.py::test_is_tok_color_dict[val2-False]
  /private/tmp/nix-build-python3.13-xonsh-0.19.9.drv-1/source/tests/test_tools.py:2048: RuntimeWarning: "1" is not a valid Token.
    assert is_tok_color_dict(val) == exp

tests/test_tools.py::test_is_tok_color_dict[val3-False]
  /private/tmp/nix-build-python3.13-xonsh-0.19.9.drv-1/source/tests/test_tools.py:2048: RuntimeWarning: "{Token.Literal.String: '123'}" contains an invalid style.
    assert is_tok_color_dict(val) == exp

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_integrations.py::test_on_postcommand_waiting - subprocess.TimeoutExpired: Command '['/nix/store/362cdd5f7slfy9r4zfvnz4zlhi...
= 1 failed, 4911 passed, 27 skipped, 172 deselected, 17 xfailed, 18 warnings in 236.87s (0:03:56) =
Exception ignored in: <_io.BufferedWriter name=14>
OSError: [Errno 9] Bad file descriptor</pre>
