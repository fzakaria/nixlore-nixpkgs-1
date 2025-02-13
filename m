From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python312Packages.pomegranate: 0.14.8 -> 1.1.0
Date: Thu, 13 Feb 2025 00:24:43 +0000
Message-ID: <381588.c2655149983@nixpkgs.nixlore.dev>
In-Reply-To: <381588@nixpkgs.nixlore.dev>
References: <381588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381588#issuecomment-2655149983
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we try: [etal/cnvkit#910](https://github.com/etal/cnvkit/pull/910) first?

Sure, done.
Unfortunately, the two tests are still failing, now with a different error:
```
=========================== short test summary info ============================
FAILED test/test_commands.py::CommandTests::test_batch - TypeError: _BaseHMM.fit() got an unexpected keyword argument 'sequences'
FAILED test/test_commands.py::CommandTests::test_segment_hmm - TypeError: _BaseHMM.fit() got an unexpected keyword argument 'sequences'
=================== 2 failed, 68 passed in 82.77s (0:01:22) ====================
```
