From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/41] haskellPackages: update stackage and hackage
Date: Mon, 22 Apr 2024 22:34:39 +0000
Message-ID: <304640.c2071062848@nixpkgs.nixlore.dev>
In-Reply-To: <304640@nixpkgs.nixlore.dev>
References: <304640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304640#issuecomment-2071062848
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thielema, I will restart the tests for comfort-glpk, because I assume this is a rare error. I record it here since you might be interested in it (and I don’t have an account on the source repo plattform):

```
Numeric.GLPK:147: *** Failed! Falsified (after 44 tests and 2 shrinks):
StorableArray.fromList (Range {rangeFrom = 'a', rangeTo = 'a'}) [-5]
([Inequality 'a' (Between (-105.0) 61.0)],[Inequality [Term (-1.0) 'a'] (Between 5.0 23.0),Inequality [Term (-2.0) 'a'] (LessEqual 23.0),Inequality [Term (-6.0) 'a'] (GreaterEqual 18.0),Inequality [] (Between (-13.0) 21.0),Inequality [] (Between (-19.0) 23.0),Inequality [] (LessEqual 16.0),Inequality [Term (-6.0) 'a'] (Between 12.0 42.0),Inequality [] (LessEqual 7.0),Inequality [Term (-10.0) 'a'] (LessEqual 75.0),Inequality [Term 4.0 'a'] (Between (-20.0) (-13.0)),Inequality [] (Between (-11.0) 8.0),Inequality [] (LessEqual 15.0),Inequality [Term (-8.0) 'a'] (Between 29.0 40.0),Inequality [] (GreaterEqual (-24.0))])
(Minimize,StorableArray.fromList (Range {rangeFrom = 'a', rangeTo = 'a'}) [-2.0])
```
