From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python311Packages.tensordict: 0.2.1 -> 0.3.0, python311Packages.torchrl: 0.2.1 -> 0.3.0
Date: Wed, 31 Jan 2024 21:44:59 +0000
Message-ID: <285297.c1920025200@nixpkgs.nixlore.dev>
In-Reply-To: <285297@nixpkgs.nixlore.dev>
References: <285297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285297#issuecomment-1920025200
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can build `tensordict` just fine from the checked out branch.
However, the tests of `torchrl` seem to be frozen:
```
============================= test session starts ==============================
platform linux -- Python 3.11.7, pytest-7.4.3, pluggy-1.3.0
rootdir: /build/source
configfile: pytest.ini
testpaths: test
plugins: rerunfailures-13.0
collected 15422 items / 432 deselected / 14990 selected                        
 
test/smoke_test.py .                                                     [  0%]
test/test_actors.py .................................................... [  0%]
 .........................s                                                            [  0%]
 ```

Any idea why this happens @vmoens ?
