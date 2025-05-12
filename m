From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci/eval: add darwin support
Date: Mon, 12 May 2025 19:21:52 +0000
Message-ID: <406307.c2873738473@nixpkgs.nixlore.dev>
In-Reply-To: <406307@nixpkgs.nixlore.dev>
References: <406307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406307#issuecomment-2873738473
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made some changes in my fork to run a big matrix of 4x4 jobs, each eval-system on each runner-type.

Made two runs:
- before this PR: https://github.com/wolfgangwalther/nixpkgs/actions/runs/14980572553 - the macos runners all fail at the `.links` stuff
- after this PR: https://github.com/wolfgangwalther/nixpkgs/actions/runs/14980579828 - the fail with something about the sandbox

I guess, I'll need to turn the sandbox off for this test. Will continue later.
