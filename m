From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] elm: refactor file structure
Date: Thu, 28 Mar 2024 16:51:53 +0000
Message-ID: <299780.c2025679022@nixpkgs.nixlore.dev>
In-Reply-To: <299780@nixpkgs.nixlore.dev>
References: <299780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299780#issuecomment-2025679022
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like I broke `elmPackages.elm-instrument`

---

Result of `nixpkgs-review pr 299780` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- elmPackages.elm-coverage
- elmPackages.elm-verify-examples
- elmPackages.elmi-to-json

  1 package failed to build:

- elmPackages.elm-instrument

  7 packages built:

- elmPackages.create-elm-app
- elmPackages.elm
- elmPackages.elm-format
- elmPackages.elm-json
- elmPackages.elm-land
- elmPackages.elm-pages
- elmPackages.elm.doc
