From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abcmidi: 2024.02.19 -> 2024.02.25
Date: Wed, 28 Feb 2024 01:11:17 +0000
Message-ID: <291644.c1968004823@nixpkgs.nixlore.dev>
In-Reply-To: <291644@nixpkgs.nixlore.dev>
References: <291644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291644#issuecomment-1968004823
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emilytrau @mausch easyabc fails to build due to python39.pkgs.pygame:
```
======================================================================
ERROR: test_play_with_maxtime (pygame.tests.mixer_test.TestSoundPlay)
Test playing a sound with maxtime.
----------------------------------------------------------------------
Traceback (most recent call last):
  File "/nix/store/pp41zhr8m60cpxgj3vv8dyrdqzymn8x7-python3.9-pygame-2.5.2/lib/python3.9/site-packages/pygame/tests/mixer_test.py", line 919, in setUp
    mixer.init()
pygame.error: /dev/null is not a regular file

----------------------------------------------------------------------
Ran 60 tests in 0.008s

FAILED (errors=53, skipped=1, expected failures=1)
----------------------------------------------------------------------
Ran 1765 tests in 6.089s

FAILED (failures=4, errors=52)
```
