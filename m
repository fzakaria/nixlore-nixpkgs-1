From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clojure-lsp: 2023.08.06-00.28.06 -> 2024.04.22-11.50.26
Date: Fri, 21 Jun 2024 09:21:17 +0000
Message-ID: <310027.c2182366340@nixpkgs.nixlore.dev>
In-Reply-To: <310027@nixpkgs.nixlore.dev>
References: <310027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310027#issuecomment-2182366340
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Consider moving package to `by-name`.

> pkgs/by-name/cl/clojure-lsp/package.nix

(And delete top-level entry.)

Optionally:
- nixfmt (as a different commit)
- remove nested with (by nested, I mean when more than 1 `with` is used. (`with lib.maintainers; [ ]` is acceptable, for example) [What you did is fine too.]
