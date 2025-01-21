From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] testers.testBuildFailure: fix
Date: Tue, 21 Jan 2025 16:45:12 +0000
Message-ID: <375585.r2565187421@nixpkgs.nixlore.dev>
In-Reply-To: <375585@nixpkgs.nixlore.dev>
References: <375585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375585#pullrequestreview-2565187421
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good, and can confirm that the two tests pass.

Maybe unrelated, but `nix-build -A tests.replaceVars.replaceVarsWith` does _not_ pass. I was using this as a test of a usage of this tester.

Reviewed-by: philiptaron <philiptaron@users.noreply.github.com>
