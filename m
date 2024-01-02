From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openswitcher: init at 0.9.1
Date: Tue, 02 Jan 2024 14:43:40 +0000
Message-ID: <278287.c1874113246@nixpkgs.nixlore.dev>
In-Reply-To: <278287@nixpkgs.nixlore.dev>
References: <278287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278287#issuecomment-1874113246
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
FAILED test_colorspace.py::Test::test_blueramp - AssertionError: 469 != 512 within 5 delta (43 difference) : chunk 0 [cr]
FAILED test_colorspace.py::Test::test_greenramp - AssertionError: 106 != 512 within 5 delta (406 difference) : chunk 0 [cr]
FAILED test_colorspace.py::Test::test_hues - AssertionError: 409 != 512 within 5 delta (103 difference) : chunk 0 [cb]
FAILED test_colorspace.py::Test::test_primaries - AssertionError: 408 != 512 within 2 delta (104 difference) : red Cb
FAILED test_colorspace.py::Test::test_redramp - AssertionError: 409 != 512 within 5 delta (103 difference) : chunk 0 [cb]
```

Failing tests on aarch64-linux. Will report them upstream before deciding what to do with them.
