From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildPythonPackage: Add support for running tests in a separate derivation
Date: Tue, 05 Dec 2023 10:56:45 +0000
Message-ID: <272177.c1840512568@nixpkgs.nixlore.dev>
In-Reply-To: <272177@nixpkgs.nixlore.dev>
References: <272177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272177#issuecomment-1840512568
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `passthru.tests` is evaluated by OfBorg. Checks for nixpkgs contributions should be fine.
> It's possible we may want to add another Hydra attrset so it can find tests, or make Hydra smart enough to explore `passthru.tests`.

I think it would be useful to introduce a convention such as `passthru.tests.package` or `passthru.tests.source` to denote the tests that are part of the source.
