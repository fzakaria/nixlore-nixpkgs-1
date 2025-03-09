From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python313Packages.pydaikin: 2.13.8 -> 2.14.0
Date: Sun, 09 Mar 2025 22:13:22 +0000
Message-ID: <388535.c2709096696@nixpkgs.nixlore.dev>
In-Reply-To: <388535@nixpkgs.nixlore.dev>
References: <388535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388535#issuecomment-2709096696
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: builder for '/nix/store/q1xwbn6cw2g6k5i8lz859g693frhfyvz-python3.12-pydaikin-2.14.0.drv' failed with exit code 1;
       last 25 log lines:
       >     datetime.utcnow().replace(hour=23, minute=5),
       >
       > tests/test_power_sensor.py:154
       >   /private/tmp/nix-build-python3.12-pydaikin-2.14.0.drv-0/source/tests/test_power_sensor.py:154: DeprecationWarning: datetime.datetime.utcnow() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.now(datetime.UTC).
       >     datetime.utcnow().replace(hour=20, minute=0),
       >
       > tests/test_power_sensor.py::test_power_sensors[initial_date0-duration0-tick_step0]
       > tests/test_power_sensor.py::test_power_sensors[initial_date1-duration1-tick_step1]
       > tests/test_power_sensor.py::test_power_sensors[initial_date2-duration2-tick_step2]
       >   /nix/store/yj91nnzfhikjzhx8wbs1xsh0095b1zwz-python3.12-pytest-8.3.4/lib/python3.12/site-packages/_pytest/python.py:148: PytestUnhandledCoroutineWarning: async def functions are not natively supported and have been skipped.
       >   You need to install a suitable plugin for your async framework, for example:
       >     - anyio
       >     - pytest-asyncio
       >     - pytest-tornasync
       >     - pytest-trio
       >     - pytest-twisted
       >     warnings.warn(PytestUnhandledCoroutineWarning(msg.format(nodeid)))
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > =========================== short test summary info ============================
       > ERROR tests/test_init.py::test_daikinBRP069 - PermissionError: [Errno 1] Operation not permitted
       > ERROR tests/test_init.py::test_daikinBRP072C - PermissionError: [Errno 1] Operation not permitted
       > ERROR tests/test_init.py::test_daikinAirBase - PermissionError: [Errno 1] Operation not permitted
       > ERROR tests/test_skyfi.py::test_daikinSkiFi - PermissionError: [Errno 1] Operation not permitted
       > ============= 10 passed, 3 skipped, 6 warnings, 4 errors in 0.43s ==============
       For full logs, run 'nix log /nix/store/q1xwbn6cw2g6k5i8lz859g693frhfyvz-python3.12-pydaikin-2.14.0.drv'.
error: builder for '/nix/store/hdw5crpf3i32g90csbh8ylaqr8hzaagd-python3.13-pydaikin-2.14.0.drv' failed with exit code 1;
       last 25 log lines:
       >     datetime.utcnow().replace(hour=23, minute=5),
       >
       > tests/test_power_sensor.py:154
       >   /private/tmp/nix-build-python3.13-pydaikin-2.14.0.drv-0/source/tests/test_power_sensor.py:154: DeprecationWarning: datetime.datetime.utcnow() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.now(datetime.UTC).
       >     datetime.utcnow().replace(hour=20, minute=0),
       >
       > tests/test_power_sensor.py::test_power_sensors[initial_date0-duration0-tick_step0]
       > tests/test_power_sensor.py::test_power_sensors[initial_date1-duration1-tick_step1]
       > tests/test_power_sensor.py::test_power_sensors[initial_date2-duration2-tick_step2]
       >   /nix/store/80yw44v89zrf1jpl728v9iwnfwfqgyzm-python3.13-pytest-8.3.4/lib/python3.13/site-packages/_pytest/python.py:148: PytestUnhandledCoroutineWarning: async def functions are not natively supported and have been skipped.
       >   You need to install a suitable plugin for your async framework, for example:
       >     - anyio
       >     - pytest-asyncio
       >     - pytest-tornasync
       >     - pytest-trio
       >     - pytest-twisted
       >     warnings.warn(PytestUnhandledCoroutineWarning(msg.format(nodeid)))
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > =========================== short test summary info ============================
       > ERROR tests/test_init.py::test_daikinBRP069 - PermissionError: [Errno 1] Operation not permitted
       > ERROR tests/test_init.py::test_daikinBRP072C - PermissionError: [Errno 1] Operation not permitted
       > ERROR tests/test_init.py::test_daikinAirBase - PermissionError: [Errno 1] Operation not permitted
       > ERROR tests/test_skyfi.py::test_daikinSkiFi - PermissionError: [Errno 1] Operation not permitted
```
