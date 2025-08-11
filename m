From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainers/hydra-report.hs: migrate to nix-eval-jobs
Date: Mon, 11 Aug 2025 07:38:52 +0000
Message-ID: <425216.c3173594704@nixpkgs.nixlore.dev>
In-Reply-To: <425216@nixpkgs.nixlore.dev>
References: <425216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425216#issuecomment-3173594704
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe try https://github.com/NixOS/hydra/blob/79ba8fdd04ba53826aa9aaba6e25fd0d6952b3b3/doc/dev-notes.txt#L106?

That command refers to `hydra-eval-jobs`, which is replaced by `nix-eval-jobs`. I already tested the latter, so I'd say "this should work".
