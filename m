From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages: don't depend on setup hooks' bash eval (part with fewer rebuilds)
Date: Mon, 11 Nov 2024 20:48:34 +0000
Message-ID: <354811.c2468996576@nixpkgs.nixlore.dev>
In-Reply-To: <354811@nixpkgs.nixlore.dev>
References: <354811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354811#issuecomment-2468996576
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In this case, I would suggest we just disable the specific test and then continue.

The nixbuild.net aarch64-linux builder fails `test/integration/toolchains/google/test_bazeldeps.py::test_shared_windows_find_libraries`, and the OfBorg aarch64-linux builder `test/integration/remote/auth_test.py::test_token_expired`.
