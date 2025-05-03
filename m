From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.transitions: disable broken test on darwin
Date: Sat, 03 May 2025 05:02:16 +0000
Message-ID: <403532.c2848433901@nixpkgs.nixlore.dev>
In-Reply-To: <403532@nixpkgs.nixlore.dev>
References: <403532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403532#issuecomment-2848433901
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another broken test (python313.transitions):

```sh
       > =========================== short test summary info ============================
       > FAILED tests/test_states.py::TestTransitions::test_timeout_transitioning - AssertionError: False is not true
       > !!!!!!!!!!!!!!!!!!!!!!!!!! stopping after 1 failures !!!!!!!!!!!!!!!!!!!!!!!!!!!
       > ========== 1 failed, 2529 passed, 2 skipped, 35 deselected in 13.61s ===========
```
