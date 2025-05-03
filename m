From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.transitions: disable broken test on darwin
Date: Sat, 03 May 2025 22:42:32 +0000
Message-ID: <403532.c2848840631@nixpkgs.nixlore.dev>
In-Reply-To: <403532@nixpkgs.nixlore.dev>
References: <403532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403532#issuecomment-2848840631
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hydra caught another one on x86-darwin:
```sh
FAILED tests/test_threading.py::TestLockedHierarchicalTransitions::test_pickle - AssertionError: 1.113374948501587 != 1 within 0.1 delta (0.1133749485015869...
```
https://hydra.nixos.org/build/296000467
