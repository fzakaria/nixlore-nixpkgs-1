From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.chromadb: 0.5.7 -> 0.5.11
Date: Wed, 02 Oct 2024 06:51:07 +0000
Message-ID: <345372.c2387746312@nixpkgs.nixlore.dev>
In-Reply-To: <345372@nixpkgs.nixlore.dev>
References: <345372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345372#issuecomment-2387746312
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Uff, more failing tests

```text
error: builder for '/nix/store/fvad1rlcb3sxsx98l798ni2jjrazkshz-python3.11-langchain-chroma-0.1.4.drv' failed with exit code 1;
       last 10 log lines:
       > tests/integration_tests/test_vectorstores.py:257: ValueError
       > ============================= slowest 5 durations ==============================
       > 0.67s call     tests/integration_tests/test_vectorstores.py::test_chroma_with_persistence
       > 0.11s call     tests/integration_tests/test_vectorstores.py::test_chroma
       > 0.01s call     tests/integration_tests/test_vectorstores.py::test_chroma_update_document
       > 0.01s call     tests/integration_tests/test_vectorstores.py::test_chroma_search_filter
       > 0.01s call     tests/integration_tests/test_vectorstores.py::test_chroma_async
       > =========================== short test summary info ============================
       > FAILED tests/integration_tests/test_vectorstores.py::test_chroma_update_document - ValueError: The truth value of an array with more than one element is ambig...
       > =================== 1 failed, 26 passed, 3 skipped in 1.55s ====================
```
