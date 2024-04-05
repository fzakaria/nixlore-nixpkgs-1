From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next-23.11 iteration 7 - 2024-04-04
Date: Fri, 05 Apr 2024 09:24:36 +0000
Message-ID: <301438.c2039314737@nixpkgs.nixlore.dev>
In-Reply-To: <301438@nixpkgs.nixlore.dev>
References: <301438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301438#issuecomment-2039314737
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
=========================== short test summary info ============================
FAILED tests/greenio_test.py::TestGreenSocket::test_full_duplex - tests.TestIsTakingTooLong: 1
FAILED tests/greenio_test.py::TestGreenSocket::test_invalid_connection - AssertionError: Readers: Listener FdListener('read', 17, <built-in method s...
FAILED tests/greenio_test.py::TestGreenSocket::test_nonblocking_accept_mark_as_reopened - AssertionError: Readers: Listener FdListener('read', 17, <built-in method s...
FAILED tests/greenio_test.py::TestGreenSocket::test_raised_multiple_readers - AssertionError: Readers: Listener FdListener('read', 17, <built-in method s...
FAILED tests/greenio_test.py::TestGreenSocket::test_recv_into_timeout - AssertionError: Readers: Listener FdListener('read', 17, <built-in method s...
ERROR tests/greenio_test.py::TestGreenSocket::test_full_duplex - AssertionError: Readers: Listener FdListener('read', 17, <built-in method s...
= 5 failed, 562 passed, 120 skipped, 18 deselected, 1163 warnings, 1 error in 43.69s =
```
