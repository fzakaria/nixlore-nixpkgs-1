From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.aiocache: 0.12.2 -> 0.12.3
Date: Tue, 15 Oct 2024 19:38:52 +0000
Message-ID: <344605.c2414857514@nixpkgs.nixlore.dev>
In-Reply-To: <344605@nixpkgs.nixlore.dev>
References: <344605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344605#issuecomment-2414857514
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like that some tests are performance- or timing dependent. I can make another test fails locally.

```bash
[...]
collected 804 items / 1 deselected / 803 selected                              

tests/acceptance/test_base.py .......................................... [  5%]
................................................                         [ 11%]
tests/acceptance/test_decorators.py .................................... [ 15%]
.........                                                                [ 16%]
tests/acceptance/test_factory.py .......                                 [ 17%]
tests/acceptance/test_lock.py .......................................... [ 22%]
......F......                                                            [ 24%]
tests/acceptance/test_plugins.py .............                           [ 26%]
```

All tests are passing on Hydra.
