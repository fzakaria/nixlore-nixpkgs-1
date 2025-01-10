From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/eval: add eval summary before requesting reviewers
Date: Fri, 10 Jan 2025 18:27:40 +0000
Message-ID: <371528.c2583500820@nixpkgs.nixlore.dev>
In-Reply-To: <371528@nixpkgs.nixlore.dev>
References: <371528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371528#issuecomment-2583500820
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (It also means I get an email for every merge into `staging-next`.)

This just happened to me - and I not only got emails for Eval / Tag, but also for various other checks (nixfmt, nixpkgs-vet, one more I think).

I guess some pull request jobs should just not run in staging-next, right? It's technically a PR, yes, but we are already past the PR stage. We should treat it similar to the master branch in terms of CI, I think.
