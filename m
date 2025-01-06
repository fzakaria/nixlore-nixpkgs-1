From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] testers.testBuildFailure: fix structuredAttrs support
Date: Mon, 06 Jan 2025 19:29:02 +0000
Message-ID: <371337.c2573771557@nixpkgs.nixlore.dev>
In-Reply-To: <371337@nixpkgs.nixlore.dev>
References: <371337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371337#issuecomment-2573771557
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could maybe run all tests for `replaceVars` twice - once with and once without structuredAttrs. They use `testBuildFailure`, too. And replaceVars is kind of the way forward from substituteAll, which doesn't work nicely with structuredAttrs, so that would be kind of a fit :)
