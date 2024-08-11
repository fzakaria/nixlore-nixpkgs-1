From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aider-chat: init at 0.50.0 + python3Packages.pypager: init at 3.0.1
Date: Sun, 11 Aug 2024 02:34:20 +0000
Message-ID: <323927.c2282359167@nixpkgs.nixlore.dev>
In-Reply-To: <323927@nixpkgs.nixlore.dev>
References: <323927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323927#issuecomment-2282359167
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
=========================== short test summary info ============================
FAILED tests/basic/test_main.py::TestMain::test_dark_mode_sets_code_theme - EOFError
================= 1 failed, 140 passed, 6 deselected in 11.98s =================
```
I'm not sure why this test fails on darwin, but I think we can add it to `disabledTests`.
