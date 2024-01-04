From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.datadog: unbreak, run subset of tests
Date: Thu, 04 Jan 2024 02:13:49 +0000
Message-ID: <278608.c1876215680@nixpkgs.nixlore.dev>
In-Reply-To: <278608@nixpkgs.nixlore.dev>
References: <278608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278608#issuecomment-1876215680
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still failing on python310.

```
datadog> FAILED tests/integration/dogshell/test_dogshell.py::TestDogshell::test_comment - AssertionError: b''
datadog> FAILED tests/integration/dogshell/test_dogshell.py::TestDogshell::test_event - Exception: Retry limit reached for command ['event', 'show', '5309722366481...
datadog> FAILED tests/integration/dogshell/test_dogshell.py::TestDogshell::test_metrics - Exception: Retry limit reached for command ['search', 'query', '088c10ad5aa...
datadog> FAILED tests/integration/dogshell/test_dogshell.py::TestDogshell::test_timeboards - AssertionError: b''
datadog> FAILED tests/integration/dogshell/test_dogshell.py::TestDogshell::test_screenboards - AssertionError: b''
datadog> FAILED tests/integration/dogshell/test_dogshell.py::TestDogshell::test_monitors - AssertionError: b''
datadog> FAILED tests/integration/dogshell/test_dogshell.py::TestDogshell::test_host_muting - AssertionError: b''
datadog> FAILED tests/integration/dogshell/test_dogshell.py::TestDogshell::test_downtime_schedule - AssertionError: b''
datadog> FAILED tests/integration/dogshell/test_dogshell.py::TestDogshell::test_downtime_cancel_by_scope - AssertionError: b''
