From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octavePackages.financial: 0.5.3 -> 0.5.4
Date: Thu, 10 Jul 2025 09:05:43 +0000
Message-ID: <420159.c3056452618@nixpkgs.nixlore.dev>
In-Reply-To: <420159@nixpkgs.nixlore.dev>
References: <420159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420159#issuecomment-3056452618
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure in passthru tests:

```
Failure Summary:
  ..hare/octave/octave_packages/financial-0.5.4/@sde/simByEuler.m  pass    4/5   
                                                                   FAIL    1
  ...0-env/share/octave/octave_packages/financial-0.5.4/blkimpv.m  pass    6/7   
                                                                   FAIL    1
  ..0-env/share/octave/octave_packages/financial-0.5.4/blkprice.m  pass    5/6   
                                                                   FAIL    1
  ..0-env/share/octave/octave_packages/financial-0.5.4/blsdelta.m  pass    5/6   
                                                                   FAIL    1
  ...0-env/share/octave/octave_packages/financial-0.5.4/blsimpv.m  pass    6/7   
                                                                   FAIL    1
  ..-env/share/octave/octave_packages/financial-0.5.4/blslambda.m  pass    5/7   
                                                                   FAIL    2
  ..0-env/share/octave/octave_packages/financial-0.5.4/blsprice.m  pass    7/8   
                                                                   FAIL    1
  ..2.0-env/share/octave/octave_packages/financial-0.5.4/blsrho.m  pass    5/6   
                                                                   FAIL    1
  ..0-env/share/octave/octave_packages/financial-0.5.4/blstheta.m  pass    5/6   
                                                                   FAIL    1
  ..10.2.0-env/share/octave/octave_packages/financial-0.5.4/gbm.m  pass    0/1   
                                                                   FAIL    1
Summary:
  PASS                              286
  FAIL                               11
See the file /build/fntests.log for additional details.
34 (of 93) .m files have no tests.
Please help improve Octave by contributing tests for these files
(see the list in the file /build/fntests.log).
error: ignoring const execution_exception& while preparing to exit
Test failures detected in output.
error: builder for '/nix/store/s384vi4rhkpsa2hhl5l42nspvw6sifv7-octave-10.2.0-financial-0.5.4-pkg-test.drv' failed with exit code 1;
```
