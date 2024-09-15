From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.pymupdf: 1.24.8 -> 1.24.9
Date: Sun, 15 Sep 2024 15:48:46 +0000
Message-ID: <338680.c2351649366@nixpkgs.nixlore.dev>
In-Reply-To: <338680@nixpkgs.nixlore.dev>
References: <338680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338680#issuecomment-2351649366
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Issue introduced in #261113

As I mentioned on Matrix, this was introduced in #332385 from it being untested on Darwin and not updating the Darwin patch for makefile changes in MuPDF 1.24 (apparently the patch "applied" but semantic correctness was not checked)

It absolutely had nothing to do with that change, as evidenced by the Hydra build successes/failures for `nixpkgs:trunk:python312Packages.pymupdf.aarch64-darwin`
