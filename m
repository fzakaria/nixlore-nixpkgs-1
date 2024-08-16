From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.gradio: 4.40.0 -> 4.41.0
Date: Fri, 16 Aug 2024 20:28:23 +0000
Message-ID: <334719.c2294189157@nixpkgs.nixlore.dev>
In-Reply-To: <334719@nixpkgs.nixlore.dev>
References: <334719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334719#issuecomment-2294189157
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is never ending...
```
=========================== short test summary info ============================
FAILED test/test_client.py::TestAPIInfo::test_layout_components_in_output - OSError: Cannot find empty port in range: 7860-7959. You can specify a diff...
FAILED test/test_client.py::TestAPIInfo::test_layout_and_state_components_in_output - OSError: Cannot find empty port in range: 7860-7959. You can specify a diff...
FAILED test/test_client.py::test_upstream_exceptions - OSError: Cannot find empty port in range: 7860-7959. You can specify a diff...
FAILED test/test_client.py::test_httpx_kwargs - OSError: Cannot find empty port in range: 7860-7959. You can specify a diff...
==== 4 failed, 37 passed, 27 deselected, 37 xfailed, 269 warnings in 11.08s ====
```
