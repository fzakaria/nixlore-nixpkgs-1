From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311packages.jedi-language-server: 0.41.0 -> 0.41.1
Date: Thu, 26 Oct 2023 18:27:45 +0000
Message-ID: <262971.c1781632935@nixpkgs.nixlore.dev>
In-Reply-To: <262971@nixpkgs.nixlore.dev>
References: <262971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262971#issuecomment-1781632935
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@TomaSajt Could you disable the following test for `aarch64-darwin`? It fails according to ofborg:

```
tests/lsp_tests/test_diagnostics.py:333: AssertionError
=========================== short test summary info ============================
FAILED tests/lsp_tests/test_diagnostics.py::test_publish_diagnostics_on_save - AssertionError: 
======================== 1 failed, 51 passed in 26.98s =========================
```

And on the way, please fix the commit message as I explained in the previous comment.
