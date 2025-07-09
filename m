From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.datadog: 0.51.0 -> 0.52.0
Date: Wed, 09 Jul 2025 16:54:19 +0000
Message-ID: <423756.c3053351723@nixpkgs.nixlore.dev>
In-Reply-To: <423756@nixpkgs.nixlore.dev>
References: <423756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423756#issuecomment-3053351723
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 423756`
Commit: `2292918505fc23362959b583ebc5d7fa3f0c121f`

---
### `aarch64-darwin`

  :x: 10 packages failed to build:

- python312Packages.datadog
- python312Packages.datadog.dist
- python312Packages.gradient
- python312Packages.gradient-statsd
- python312Packages.gradient-statsd.dist
- python312Packages.gradient.dist
- python313Packages.datadog
- python313Packages.datadog.dist
- python313Packages.gradient-statsd
- python313Packages.gradient-statsd.dist

---

Error logs: `aarch64-darwin`

python312Packages.datadog
<pre>tests/unit/util/test_cli.py::TestCLI::test_parse_date
tests/unit/util/test_cli.py::TestCLI::test_parse_date
tests/unit/util/test_cli.py::TestCLI::test_parse_date
tests/unit/util/test_cli.py::TestCLI::test_parse_date_as_epoch_timestamp
tests/unit/util/test_cli.py::TestCLI::test_parse_date_as_epoch_timestamp
tests/unit/util/test_cli.py::TestCLI::test_parse_date_as_epoch_timestamp
  /private/tmp/nix-build-python3.12-datadog-0.52.0.drv-0/source/datadog/util/cli.py:124: DeprecationWarning: datetime.datetime.utcfromtimestamp() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.fromtimestamp(timestamp, datetime.UTC).
    return datetime.utcfromtimestamp(float(seconds))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/integration/dogstatsd/test_statsd_sender.py::test_socket_connection[-2-True] - OSError: AF_UNIX path too long
FAILED tests/integration/dogstatsd/test_statsd_sender.py::test_socket_connection[-1-True] - OSError: AF_UNIX path too long
FAILED tests/integration/dogstatsd/test_statsd_sender.py::test_socket_connection[unix://-2-True] - OSError: AF_UNIX path too long
FAILED tests/integration/dogstatsd/test_statsd_sender.py::test_socket_connection[unix://-1-True] - OSError: AF_UNIX path too long
FAILED tests/integration/dogstatsd/test_statsd_sender.py::test_socket_connection[unixstream://-2-False] - OSError: AF_UNIX path too long
FAILED tests/integration/dogstatsd/test_statsd_sender.py::test_socket_connection[unixstream://-1-True] - OSError: AF_UNIX path too long
FAILED tests/integration/dogstatsd/test_statsd_sender.py::test_socket_connection[unixgram://-2-True] - OSError: AF_UNIX path too long
FAILED tests/integration/dogstatsd/test_statsd_sender.py::test_socket_connection[unixgram://-1-False] - OSError: AF_UNIX path too long
= 8 failed, 339 passed, 1 skipped, 26 deselected, 9 warnings in 79.18s (0:01:19) =</pre>

python313Packages.datadog
<pre>tests/unit/util/test_cli.py::TestCLI::test_parse_date
tests/unit/util/test_cli.py::TestCLI::test_parse_date
tests/unit/util/test_cli.py::TestCLI::test_parse_date
tests/unit/util/test_cli.py::TestCLI::test_parse_date_as_epoch_timestamp
tests/unit/util/test_cli.py::TestCLI::test_parse_date_as_epoch_timestamp
tests/unit/util/test_cli.py::TestCLI::test_parse_date_as_epoch_timestamp
  /private/tmp/nix-build-python3.13-datadog-0.52.0.drv-0/source/datadog/util/cli.py:124: DeprecationWarning: datetime.datetime.utcfromtimestamp() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.fromtimestamp(timestamp, datetime.UTC).
    return datetime.utcfromtimestamp(float(seconds))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/integration/dogstatsd/test_statsd_sender.py::test_socket_connection[-2-True] - OSError: AF_UNIX path too long
FAILED tests/integration/dogstatsd/test_statsd_sender.py::test_socket_connection[-1-True] - OSError: AF_UNIX path too long
FAILED tests/integration/dogstatsd/test_statsd_sender.py::test_socket_connection[unix://-2-True] - OSError: AF_UNIX path too long
FAILED tests/integration/dogstatsd/test_statsd_sender.py::test_socket_connection[unix://-1-True] - OSError: AF_UNIX path too long
FAILED tests/integration/dogstatsd/test_statsd_sender.py::test_socket_connection[unixstream://-2-False] - OSError: AF_UNIX path too long
FAILED tests/integration/dogstatsd/test_statsd_sender.py::test_socket_connection[unixstream://-1-True] - OSError: AF_UNIX path too long
FAILED tests/integration/dogstatsd/test_statsd_sender.py::test_socket_connection[unixgram://-2-True] - OSError: AF_UNIX path too long
FAILED tests/integration/dogstatsd/test_statsd_sender.py::test_socket_connection[unixgram://-1-False] - OSError: AF_UNIX path too long
= 8 failed, 339 passed, 1 skipped, 26 deselected, 20 warnings in 80.48s (0:01:20) =</pre>
