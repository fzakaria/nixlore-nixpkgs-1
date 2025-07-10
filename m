From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.datadog: 0.51.0 -> 0.52.0
Date: Thu, 10 Jul 2025 14:29:26 +0000
Message-ID: <423845.c3057693576@nixpkgs.nixlore.dev>
In-Reply-To: <423845@nixpkgs.nixlore.dev>
References: <423845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423845#issuecomment-3057693576
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails for me on Darwin (on GitHub Actions) with `sandbox = true` or `sandbox = relaxed`. But works with `sandbox = false`.

## `nixpkgs-review` result for [#423845](https://github.com/NixOS/nixpkgs/pull/423845)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 423845 `

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/16196441351

---
### `x86_64-linux`

  :white_check_mark: 11 packages built:

- home-assistant-component-tests.datadog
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
### `aarch64-linux`

  :white_check_mark: 11 packages built:

- home-assistant-component-tests.datadog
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
### `x86_64-darwin` (sandbox = false)

  :white_check_mark: 10 packages built:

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
### `aarch64-darwin` (sandbox = false)

  :white_check_mark: 10 packages built:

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

## `nixpkgs-review` result for [#423845](https://github.com/NixOS/nixpkgs/pull/423845)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 423845 `

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/16196437512

---
### `x86_64-linux`

  :white_check_mark: 11 packages built:

- home-assistant-component-tests.datadog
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
### `aarch64-linux`

  :white_check_mark: 11 packages built:

- home-assistant-component-tests.datadog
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
### `x86_64-darwin` (sandbox = relaxed)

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

Error logs: `x86_64-darwin`

python312Packages.datadog
<pre>=============================== warnings summary ===============================
tests/unit/threadstats/test_threadstats.py::TestUnitThreadStats::test_basic_lambda_decorator
tests/unit/threadstats/test_threadstats.py::TestUnitThreadStats::test_embedded_lambda_decorator
tests/unit/threadstats/test_threadstats.py::TestUnitThreadStats::test_embedded_lambda_decorator
  /nix/build/nix-build-python3.12-datadog-0.52.0.drv-0/source/datadog/threadstats/aws_lambda.py:72: DeprecationWarning: datadog_lambda_wrapper() is relocated to https://git.io/fjy8o
    warnings.warn("datadog_lambda_wrapper() is relocated to https://git.io/fjy8o", DeprecationWarning)

tests/unit/util/test_cli.py::TestCLI::test_parse_date
tests/unit/util/test_cli.py::TestCLI::test_parse_date
tests/unit/util/test_cli.py::TestCLI::test_parse_date
tests/unit/util/test_cli.py::TestCLI::test_parse_date_as_epoch_timestamp
tests/unit/util/test_cli.py::TestCLI::test_parse_date_as_epoch_timestamp
tests/unit/util/test_cli.py::TestCLI::test_parse_date_as_epoch_timestamp
  /nix/build/nix-build-python3.12-datadog-0.52.0.drv-0/source/datadog/util/cli.py:124: DeprecationWarning: datetime.datetime.utcfromtimestamp() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.fromtimestamp(timestamp, datetime.UTC).
    return datetime.utcfromtimestamp(float(seconds))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/unit/dogstatsd/test_statsd.py::TestDogStatsd::test_dedicated_uds_telemetry_dest - PermissionError: [Errno 1] Operation not permitted
= 1 failed, 338 passed, 1 skipped, 34 deselected, 9 warnings in 86.28s (0:01:26) =</pre>

python313Packages.datadog
<pre>
tests/unit/threadstats/test_threadstats.py::TestUnitThreadStats::test_basic_lambda_decorator
tests/unit/threadstats/test_threadstats.py::TestUnitThreadStats::test_embedded_lambda_decorator
tests/unit/threadstats/test_threadstats.py::TestUnitThreadStats::test_embedded_lambda_decorator
  /nix/build/nix-build-python3.13-datadog-0.52.0.drv-0/source/datadog/threadstats/aws_lambda.py:72: DeprecationWarning: datadog_lambda_wrapper() is relocated to https://git.io/fjy8o
    warnings.warn("datadog_lambda_wrapper() is relocated to https://git.io/fjy8o", DeprecationWarning)

tests/unit/util/test_cli.py::TestCLI::test_parse_date
tests/unit/util/test_cli.py::TestCLI::test_parse_date
tests/unit/util/test_cli.py::TestCLI::test_parse_date
tests/unit/util/test_cli.py::TestCLI::test_parse_date_as_epoch_timestamp
tests/unit/util/test_cli.py::TestCLI::test_parse_date_as_epoch_timestamp
tests/unit/util/test_cli.py::TestCLI::test_parse_date_as_epoch_timestamp
  /nix/build/nix-build-python3.13-datadog-0.52.0.drv-0/source/datadog/util/cli.py:124: DeprecationWarning: datetime.datetime.utcfromtimestamp() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.fromtimestamp(timestamp, datetime.UTC).
    return datetime.utcfromtimestamp(float(seconds))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/unit/dogstatsd/test_statsd.py::TestDogStatsd::test_dedicated_uds_telemetry_dest - PermissionError: [Errno 1] Operation not permitted
= 1 failed, 338 passed, 1 skipped, 34 deselected, 20 warnings in 85.18s (0:01:25) =</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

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
<pre>=============================== warnings summary ===============================
tests/unit/threadstats/test_threadstats.py::TestUnitThreadStats::test_basic_lambda_decorator
tests/unit/threadstats/test_threadstats.py::TestUnitThreadStats::test_embedded_lambda_decorator
tests/unit/threadstats/test_threadstats.py::TestUnitThreadStats::test_embedded_lambda_decorator
  /nix/build/nix-build-python3.12-datadog-0.52.0.drv-0/source/datadog/threadstats/aws_lambda.py:72: DeprecationWarning: datadog_lambda_wrapper() is relocated to https://git.io/fjy8o
    warnings.warn("datadog_lambda_wrapper() is relocated to https://git.io/fjy8o", DeprecationWarning)

tests/unit/util/test_cli.py::TestCLI::test_parse_date
tests/unit/util/test_cli.py::TestCLI::test_parse_date
tests/unit/util/test_cli.py::TestCLI::test_parse_date
tests/unit/util/test_cli.py::TestCLI::test_parse_date_as_epoch_timestamp
tests/unit/util/test_cli.py::TestCLI::test_parse_date_as_epoch_timestamp
tests/unit/util/test_cli.py::TestCLI::test_parse_date_as_epoch_timestamp
  /nix/build/nix-build-python3.12-datadog-0.52.0.drv-0/source/datadog/util/cli.py:124: DeprecationWarning: datetime.datetime.utcfromtimestamp() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.fromtimestamp(timestamp, datetime.UTC).
    return datetime.utcfromtimestamp(float(seconds))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/unit/dogstatsd/test_statsd.py::TestDogStatsd::test_dedicated_uds_telemetry_dest - PermissionError: [Errno 1] Operation not permitted
= 1 failed, 338 passed, 1 skipped, 34 deselected, 9 warnings in 79.57s (0:01:19) =</pre>

python313Packages.datadog
<pre>
tests/unit/threadstats/test_threadstats.py::TestUnitThreadStats::test_basic_lambda_decorator
tests/unit/threadstats/test_threadstats.py::TestUnitThreadStats::test_embedded_lambda_decorator
tests/unit/threadstats/test_threadstats.py::TestUnitThreadStats::test_embedded_lambda_decorator
  /nix/build/nix-build-python3.13-datadog-0.52.0.drv-0/source/datadog/threadstats/aws_lambda.py:72: DeprecationWarning: datadog_lambda_wrapper() is relocated to https://git.io/fjy8o
    warnings.warn("datadog_lambda_wrapper() is relocated to https://git.io/fjy8o", DeprecationWarning)

tests/unit/util/test_cli.py::TestCLI::test_parse_date
tests/unit/util/test_cli.py::TestCLI::test_parse_date
tests/unit/util/test_cli.py::TestCLI::test_parse_date
tests/unit/util/test_cli.py::TestCLI::test_parse_date_as_epoch_timestamp
tests/unit/util/test_cli.py::TestCLI::test_parse_date_as_epoch_timestamp
tests/unit/util/test_cli.py::TestCLI::test_parse_date_as_epoch_timestamp
  /nix/build/nix-build-python3.13-datadog-0.52.0.drv-0/source/datadog/util/cli.py:124: DeprecationWarning: datetime.datetime.utcfromtimestamp() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.fromtimestamp(timestamp, datetime.UTC).
    return datetime.utcfromtimestamp(float(seconds))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/unit/dogstatsd/test_statsd.py::TestDogStatsd::test_dedicated_uds_telemetry_dest - PermissionError: [Errno 1] Operation not permitted
= 1 failed, 338 passed, 1 skipped, 34 deselected, 20 warnings in 82.41s (0:01:22) =</pre>
