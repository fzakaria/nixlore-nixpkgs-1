From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mitmproxy: 11.1.3 -> 12.0.0
Date: Thu, 01 May 2025 21:48:58 +0000
Message-ID: <403044.c2845855989@nixpkgs.nixlore.dev>
In-Reply-To: <403044@nixpkgs.nixlore.dev>
References: <403044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403044#issuecomment-2845855989
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`wapiti` seems to be failing on `darwin` but I suspect tests to simply be flaky:
```
=========================== short test summary info ============================
FAILED tests/web/test_persister.py::test_persister_basic - PermissionError: [Errno 13] Permission denied: '/tmp/crawl.db'
FAILED tests/web/test_persister.py::test_persister_forms - PermissionError: [Errno 13] Permission denied: '/tmp/crawl.db'
FAILED tests/web/test_persister.py::test_raw_post - PermissionError: [Errno 13] Permission denied: '/tmp/crawl.db'
================ 3 failed, 239 passed, 133 deselected in 15.58s ================
```
