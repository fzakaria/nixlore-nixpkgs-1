From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloud-init: 24.2 -> 24.3
Date: Wed, 27 Nov 2024 09:16:40 +0000
Message-ID: <357780.c2503334895@nixpkgs.nixlore.dev>
In-Reply-To: <357780@nixpkgs.nixlore.dev>
References: <357780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357780#issuecomment-2503334895
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: builder for '/nix/store/phbwmg60wcj7b70rmjh30y0z1vrrb8na-cloud-init-24.3.drv' failed with exit code 1;
       last 10 log lines:
       >
       > tests/unittests/sources/azure/test_kvp.py::TestReportSuccessToHost::test_report_success_to_host
       >   /build/source/tests/unittests/sources/azure/test_kvp.py:14: DeprecationWarning: datetime.datetime.utcnow() is deprecated and scheduled for removal in a future version. Use timezone-aware objects to represent datetimes in UTC: datetime.datetime.now(datetime.UTC).
       >     timestamp = datetime.utcnow()
       >
       > -- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
       > =========================== short test summary info ============================
       > FAILED tests/unittests/cmd/devel/test_logs.py::TestCollectLogs::test_logs_and_installer_ignore_sensitive_flag - PermissionError: [Errno 1] Operation not permitted: '/tmp/pytest-of-nixbld/...
       > FAILED tests/unittests/cmd/devel/test_logs.py::TestCollectLogs::test_root_read_only_not_collected_on_redact - PermissionError: [Errno 1] Operation not permitted: '/tmp/pytest-of-nixbld/...
       > = 2 failed, 5058 passed, 7 skipped, 45 deselected, 18 xfailed, 640 warnings in 83.05s (0:01:23) =
       For full logs, run 'nix log /nix/store/phbwmg60wcj7b70rmjh30y0z1vrrb8na-cloud-init-24.3.drv'.
error: 1 dependencies of derivation '/nix/store/72mklxfnac9mfsjivkbp0z28c7z98li3-review-shell.drv' failed to build

Link to currently reviewing PR:
https://github.com/NixOS/nixpkgs/pull/357780

2 packages failed to build:
cloud-init cloud-init.dist
```
