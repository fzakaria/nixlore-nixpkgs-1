From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] testers.testBuildFailure: fix
Date: Tue, 21 Jan 2025 17:32:07 +0000
Message-ID: <375585.c2605349424@nixpkgs.nixlore.dev>
In-Reply-To: <375585@nixpkgs.nixlore.dev>
References: <375585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375585#issuecomment-2605349424
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe unrelated, but `nix-build -A tests.replaceVars.replaceVarsWith` does _not_ pass. I was using this as a test of a usage of this tester.

I wonder whether that ever worked. It sure looks like it should fail, because the succeeds case compares a directory vs a file. I don't understand why that didn't show up in #365347.
