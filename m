From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainers/hydra-report.hs: migrate to nix-eval-jobs
Date: Fri, 08 Aug 2025 16:07:10 +0000
Message-ID: <425216.c3168434240@nixpkgs.nixlore.dev>
In-Reply-To: <425216@nixpkgs.nixlore.dev>
References: <425216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425216#issuecomment-3168434240
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another idea, entirely: At the cost of a bit of complexity, treat the maintainers for `haskellPackages` attributes separately and look them up in `main.yaml` directly. Only look up everything else via `release-haskell.nix`.
