From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages: don't depend on setup hooks' bash eval (part with fewer rebuilds)
Date: Tue, 12 Nov 2024 20:10:58 +0000
Message-ID: <354811.c2471478458@nixpkgs.nixlore.dev>
In-Reply-To: <354811@nixpkgs.nixlore.dev>
References: <354811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354811#issuecomment-2471478458
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > In this case, I would suggest we just disable the specific test and then continue.
> 
> The nixbuild.net aarch64-linux builder fails `test/integration/toolchains/google/test_bazeldeps.py::test_shared_windows_find_libraries`, and the OfBorg aarch64-linux builder `test/integration/remote/auth_test.py::test_token_expired`.

I disabled the `test_shared_windows_find_libraries` test. Let's see whether the test failure of OfBorg is repeatable as well or whether it might have been a load issue or so.

@ShamrockLee Can you test with nixbuild.net again?
