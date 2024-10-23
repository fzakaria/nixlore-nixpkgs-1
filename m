From: "kalekseev" <kalekseev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruff: move to buildPythonPackage
Date: Wed, 23 Oct 2024 15:35:29 +0000
Message-ID: <350654.c2432656854@nixpkgs.nixlore.dev>
In-Reply-To: <350654@nixpkgs.nixlore.dev>
References: <350654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350654#issuecomment-2432656854
X-GitHub-Login: kalekseev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@baloo 

> https://github.com/NixOS/nixpkgs/pull/350731 raises the upper bound for ruff

can we use `pythonRelaxDeps = [ "ruff" ];` for such packages that pins ruff to make `ruff` updates independendent from the downstream pacakges? It make sense to pin for `ruff-lsp` but pinning for openapi client seems like a useless friction.
