From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.openai: 1.52.1 -> 1.54.5
Date: Thu, 21 Nov 2024 09:14:51 +0000
Message-ID: <354068.r2450708812@nixpkgs.nixlore.dev>
In-Reply-To: <354068@nixpkgs.nixlore.dev>
References: <354068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354068#pullrequestreview-2450708812
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Tests fail
```
=================================== FAILURES ===================================
______________________ TestAsyncOpenAI.test_get_platform _______________________
tests/test_client.py:1803: in test_get_platform
    raise AssertionError("calling get_platform using asyncify resulted in a non-zero exit code")
E   AssertionError: calling get_platform using asyncify resulted in a non-zero exit code
----------------------------- Captured stderr call -----------------------------
Traceback (most recent call last):
  File "<string>", line 3, in <module>
ModuleNotFoundError: No module named 'nest_asyncio'
=============================== inline snapshot ================================
=========================== short test summary info ============================
FAILED tests/test_client.py::TestAsyncOpenAI::test_get_platform - AssertionError: calling get_platform using asyncify resulted in a non-zero ...
```
