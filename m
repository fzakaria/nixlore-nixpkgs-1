From: "proux01" <proux01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coqPackages.coq-elpi: enable override of ocamlPackages.elpi
Date: Fri, 17 Jan 2025 13:43:43 +0000
Message-ID: <374505.c2598397891@nixpkgs.nixlore.dev>
In-Reply-To: <374505@nixpkgs.nixlore.dev>
References: <374505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374505#issuecomment-2598397891
X-GitHub-Login: proux01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vbgl in CI like coq-elpi or hierarchy-builder, we often need to override the version of ocamlPackages.elpi, which we can currently only do for coqPackages.coq-elpi master, this hack enables it

CI "green":
* here
* on https://github.com/coq-community/coq-nix-toolbox/pull/311 checking that it doesn't break anythin
* on https://github.com/math-comp/hierarchy-builder/pull/501 checking that it indeed works
