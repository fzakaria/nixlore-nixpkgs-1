From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.jaxtyping: 0.2.31 -> 0.2.33
Date: Fri, 12 Jul 2024 14:41:05 +0000
Message-ID: <326520.c2225738752@nixpkgs.nixlore.dev>
In-Reply-To: <326520@nixpkgs.nixlore.dev>
References: <326520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326520#issuecomment-2225738752
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

equinox is failing with:
```
=========================== short test summary info ============================
FAILED tests/test_errors.py::test_traceback_runtime_eqx - assert 3 == 2
======= 1 failed, 390 passed, 1 skipped, 57 warnings in 64.44s (0:01:04) =======
```

See complete logs [here](https://pastebin.com/XqcqUHvd).

Any idea @patrick-kidger ?
