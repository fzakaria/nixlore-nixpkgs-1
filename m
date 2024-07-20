From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_gradle:_8.8_=E2=86=92_8.10?=
Date: Sat, 20 Jul 2024 12:20:38 +0000
Message-ID: <327853.c2241116954@nixpkgs.nixlore.dev>
In-Reply-To: <327853@nixpkgs.nixlore.dev>
References: <327853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327853#issuecomment-2241116954
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The diffoscope failure is from the test suite. The test fails in current `master` too, so not related to the version bump.

```
tests/comparators/test_jpeg_image.py::test_has_visuals FAILED            [ 34%]
```
