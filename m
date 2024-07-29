From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.scikit-fuzzy: unstable-2022-11-07 -> unstable-2023-09-14
Date: Mon, 29 Jul 2024 13:08:01 +0000
Message-ID: <330854.c2255893125@nixpkgs.nixlore.dev>
In-Reply-To: <330854@nixpkgs.nixlore.dev>
References: <330854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330854#issuecomment-2255893125
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emilazy getting this weird build failure from the checkPhase
```
============================= test session starts ==============================
platform linux -- Python 3.12.4, pytest-7.4.4, pluggy-1.5.0
rootdir: /build/source
configfile: pyproject.toml
collected 166 items / 1 error                                                  
run-last-failure: None

==================================== ERRORS ====================================
____________ ERROR collecting skfuzzy/cluster/tests/test_cmeans.py _____________
import file mismatch:
imported module 'test_cmeans' has this __file__ attribute:
  /build/source/build/lib/skfuzzy/cluster/tests/test_cmeans.py
which is not the same as the test file we want to collect:
  /build/source/skfuzzy/cluster/tests/test_cmeans.py
HINT: remove __pycache__ / .pyc files and/or use a unique basename for your test file modules
=========================== short test summary info ============================
ERROR skfuzzy/cluster/tests/test_cmeans.py
!!!!!!!!!!!!!!!!!!!!!!!!!! stopping after 1 failures !!!!!!!!!!!!!!!!!!!!!!!!!!!
=============================== 1 error in 1.00s ===============================
```
