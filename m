From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ladybird: darwin not built by github actions for PRs
Date: Mon, 12 May 2025 20:47:19 +0000
Message-ID: <386615.c2873985774@nixpkgs.nixlore.dev>
In-Reply-To: <386615@nixpkgs.nixlore.dev>
References: <386615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/386615#issuecomment-2873985774
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just checked the latest ladybird PR, it seems to work fine: https://github.com/NixOS/nixpkgs/runs/41938354218

The darwin builds for `nixosTests.ladybird` are skipped (expected), but those for `ladybird` are run (and failing).

Note that GitHub Actions doesn't build any packages at all - that's ofborg doing that.
