From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.cmsdials: 1.3.0 -> 1.4.0
Date: Sat, 09 Nov 2024 03:13:14 +0000
Message-ID: <354397.r2425174065@nixpkgs.nixlore.dev>
In-Reply-To: <354397@nixpkgs.nixlore.dev>
References: <354397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354397#pullrequestreview-2425174065
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM.

I ran the PyTest checks with my "client secret key", and all the tests pass.

```
Running phase: pytestCheckPhase
Executing pytestCheckPhase
========================= test session starts =========================
platform linux -- Python 3.12.7, pytest-8.3.3, pluggy-1.5.0
rootdir: /dev/shm/source
configfile: pyproject.toml
collected 44 items                                                    

tests/integration/test_auth_client.py ...                       [  6%]
tests/integration/test_file_index_client.py ......              [ 20%]
tests/integration/test_h1d_client.py ......                     [ 34%]
tests/integration/test_h2d_client.py ......                     [ 47%]
tests/integration/test_lumisection_client.py ......             [ 61%]
tests/integration/test_mes_client.py ......                     [ 75%]
tests/integration/test_oms_proxy_client.py ...                  [ 81%]
tests/integration/test_resume.py ..                             [ 86%]
tests/integration/test_run_client.py ......                     [100%]

=================== 44 passed in 695.71s (0:11:35) ====================
Finished executing pytestCheckPhase
pytestCheckPhase completed in 11 minutes 36 seconds
```

I also checked the source checksum manually with `nix-prefetch-github`, and the hash matches.

Reviewed-by: ShamrockLee <ShamrockLee@users.noreply.github.com>
