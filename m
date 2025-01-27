From: "itepastra" <itepastra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_python3Packages.ixia:_1.3.2_=E2=86=92_2.0.0,_od?= =?utf-8?q?dsprout:_0.1.1_=E2=86=92_0.1.2?=
Date: Mon, 27 Jan 2025 07:13:55 +0000
Message-ID: <377152.rc1930066096@nixpkgs.nixlore.dev>
In-Reply-To: <377152.patch.b50e89f410ae@nixpkgs.nixlore.dev>
References: <377152@nixpkgs.nixlore.dev> <377152.patch.b50e89f410ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377152#discussion_r1930066096
X-GitHub-Login: itepastra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/oddsprout/default.nix b/pkgs/development/python-modules/oddsprout/default.nix
> @@ -21,25 +20,16 @@ buildPythonPackage rec {
> [...]
> -      url = "https://github.com/trag1c/oddsprout/commit/59713a797e7748d48f59f92397981c93a81f2c28.patch";
> -      hash = "sha256-GAIQQi5s4D6KbTSgmP2hlBizLATxtJ/hzpWqPX4O0U4=";
> -    })
> -  ];
> -
>    # has one test `test_main_recursion_error`
>    # that has a very low (~1%) but nonzero chance to fail,
>    # this is known upstream (https://github.com/trag1c/oddsprout/issues/5)

The chance of an error has been decreased to ~10^-10 by trying the test 5 times. So I think this comment can be removed.
