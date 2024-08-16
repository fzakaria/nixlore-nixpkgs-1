From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python311Packages.gradio: 4.40.0 -> 4.41.0
Date: Fri, 16 Aug 2024 12:33:56 +0000
Message-ID: <334719.c2293430091@nixpkgs.nixlore.dev>
In-Reply-To: <334719@nixpkgs.nixlore.dev>
References: <334719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334719#issuecomment-2293430091
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`test_multimodal_api` is failing too on `darwin`:
```
=========================== short test summary info ============================
FAILED test/test_chat_interface.py::TestAPI::test_multimodal_api[tuples] - OSError: Cannot find empty port in range: 7860-7959. You can specify a diff...
!!!!!!!!!!!!!!!!!!!!!!!!!! stopping after 1 failures !!!!!!!!!!!!!!!!!!!!!!!!!!!
========= 1 failed, 197 passed, 151 deselected, 211 warnings in 12.16s =========
```
