From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.{crypton,SHA}: disable tests on aarch32
Date: Wed, 08 Nov 2023 08:47:52 +0000
Message-ID: <266213.c1801340304@nixpkgs.nixlore.dev>
In-Reply-To: <266213@nixpkgs.nixlore.dev>
References: <266213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266213#issuecomment-1801340304
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@misuzu Thanks for reporting this.

We're generally reluctant to disable tests for security-related Haskell libraries, at least without a confirmation from upstream.

If you could debug exactly why the tests are failing (and prove that the tests are incorrect, not the library itself) on https://github.com/GaloisInc/SHA/issues/16, that would probably help get the upstream maintainer to respond faster.
