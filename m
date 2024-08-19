From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] python312Packages.langchain: 0.2.9 -> 0.2.14
Date: Mon, 19 Aug 2024 21:43:21 +0000
Message-ID: <334715.c2297509442@nixpkgs.nixlore.dev>
In-Reply-To: <334715@nixpkgs.nixlore.dev>
References: <334715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334715#issuecomment-2297509442
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

x86 test failures due to comparing execution times with magic values. So these should be be disabled universally.
```sh
> FAILED tests/unit_tests/language_models/chat_models/test_rate_limiting.py::test_rate_limit_invoke - assert (1724100854.8413777 - 1724100854.6739) < 0.15
> FAILED tests/unit_tests/language_models/chat_models/test_rate_limiting.py::test_rate_limit_astream - assert 0.1 < (1724100856.3672216 - 1724100856.3302705)
```
