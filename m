From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pkgs/top-level: make package sets composable
Date: Wed, 18 Dec 2024 07:50:08 +0000
Message-ID: <303849.c2550593062@nixpkgs.nixlore.dev>
In-Reply-To: <303849@nixpkgs.nixlore.dev>
References: <303849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303849#issuecomment-2550593062
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What is the evaluation memory increase of this pull request? On other pull requests we don't go out of memory.

It could be the test-suite for composition of package sets in `pkgs/test/top-level/default.nix`. This takes a while to eval for me locally, too. I will put that in a separate PR to check.
