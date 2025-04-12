From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/workflows/nix-parse-v2: also check parseability with Nix 2.3
Date: Sat, 12 Apr 2025 12:31:01 +0000
Message-ID: <398122.r2762153691@nixpkgs.nixlore.dev>
In-Reply-To: <398122@nixpkgs.nixlore.dev>
References: <398122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398122#pullrequestreview-2762153691
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> See https://github.com/sternenseemann/nixpkgs/actions/runs/14419515028?pr=2 for an example run.

Since this only runs on changed files, but the test PR didn't have any, I think this only tested the install.

Are we sure that currently all files on master parse with nix 2.3, so that CI doesn't start failing for unrelated changes?
