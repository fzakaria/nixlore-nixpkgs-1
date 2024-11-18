From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: timeout in python312Packages.eventlet (0.37.0)
Date: Mon, 18 Nov 2024 15:30:42 +0000
Message-ID: <356996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356996
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Steps To Reproduce

1. build python312Packages.eventlet

## Build log

Build Log
```
=================================== FAILURES ===================================
______________ TestHttpd.test_server_connection_timeout_exception ______________
self = <tests.wsgi_test.TestHttpd testMethod=test_server_connection_timeout_exception>

    def tearDown(self):
>       greenthread.kill(self.killer)

tests/wsgi_test.py:241
E       tests.TestIsTakingTooLong: 5

eventlet/greenthread.py:346: TestIsTakingTooLong
=============================== warnings summary ===============================
```
## Metadata

doesn't matter

## Notify maintainers

@SuperSandro2000

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/356996
