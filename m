From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python312Packages.twisted
Date: Wed, 07 Aug 2024 11:59:08 +0000
Message-ID: <332982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332982
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Build on x86_64-darwin, Hydra. It builds fine on a native Intel machine, so this may well be a Rosetta issue.

### Build log
One test fails:
```
twisted.internet.test.test_tcp
  AbortConnectionTests_AsyncioSelectorReactorTests
    test_clientAbortsConnectionThenLosesConnection ...                     [OK]
    test_clientAbortsConnectionTwice ...                                   [OK]
    test_dataReceivedAbort ...                                             [OK]
    test_dataReceivedThrows ...                                            [OK]
    test_fullWriteBuffer ...                                            [ERROR]
    test_fullWriteBufferAfterByteExchange ...                              [OK]
```
Rest seems ok, full log https://hydra.nixos.org/build/268277364/nixlog/1

### Notify maintainers
Cc @NixOS/darwin-maintainers 

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/332982
