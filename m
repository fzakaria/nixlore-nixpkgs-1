From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electrum-grs: refactor
Date: Fri, 25 Oct 2024 07:46:11 +0000
Message-ID: <350889.c2437119572@nixpkgs.nixlore.dev>
In-Reply-To: <350889@nixpkgs.nixlore.dev>
References: <350889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350889#issuecomment-2437119572
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most of the refactoring was already done for `...electrum/default.nix` with [b3d9e85](https://github.com/NixOS/nixpkgs/commit/b3d9e85d5333e7c142cc6ef318b64994e72ce12d). `nixfmt` was applied to ensure that the build doesn't not fail in the CI.

Sure, ordering, fixing warning (`--replace`vs. `--replace-fail`), using Python-related helpers (`pythonRelaxDeps` vs. `substituteInPlace`) or modernize the build-system can be considered opinionated.
