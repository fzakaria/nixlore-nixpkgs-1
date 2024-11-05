From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] arrow-cpp: 17.0.0 -> 18.0.0
Date: Tue, 05 Nov 2024 04:37:14 +0000
Message-ID: <351868.r2414604177@nixpkgs.nixlore.dev>
In-Reply-To: <351868@nixpkgs.nixlore.dev>
References: <351868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351868#pullrequestreview-2414604177
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`arrow-cpp` fails to build due to a test:
```
arrow-cpp> 99% tests passed, 1 tests failed out of 90
arrow-cpp>
arrow-cpp> Label Time Summary:
arrow-cpp> arrow-compute-tests    =  12.43 sec*proc (13 tests)
arrow-cpp> arrow-tests            =  41.25 sec*proc (39 tests)
arrow-cpp> arrow_acero            =  46.71 sec*proc (13 tests)
arrow-cpp> arrow_dataset          =  24.29 sec*proc (13 tests)
arrow-cpp> arrow_flight           =   0.51 sec*proc (1 test)
arrow-cpp> arrow_flight_sql       =   0.85 sec*proc (1 test)
arrow-cpp> arrow_substrait        =   0.52 sec*proc (1 test)
arrow-cpp> filesystem             =   2.04 sec*proc (3 tests)
arrow-cpp> parquet-tests          =  14.99 sec*proc (9 tests)
arrow-cpp> unittest               = 141.57 sec*proc (90 tests)
arrow-cpp>
arrow-cpp> Total Test time (real) =  24.70 sec
arrow-cpp>
arrow-cpp> The following tests FAILED:
arrow-cpp> 	  4 - arrow-misc-test (Failed)
arrow-cpp> Errors while running CTest
```
