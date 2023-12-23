From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages.postgrest: 10.1.1 -> 12.0.2 and fix build
Date: Sat, 23 Dec 2023 12:10:14 +0000
Message-ID: <275614.c1868281261@nixpkgs.nixlore.dev>
In-Reply-To: <275614@nixpkgs.nixlore.dev>
References: <275614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275614#issuecomment-1868281261
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The nixos test would be overkill, unless it's for testing a postgrest nixos module.

I would be inclined to say that running the postgrest haskell package tests is more trouble than it's worth. But perhaps there are a subset of tests which don't need a postgresql server. In that case you could set `testTarget` and/or `testFlags` to filter test suites and test cases.

The authors of postgrest may have some suggestions about what could be put in the checkPhase of this package.
