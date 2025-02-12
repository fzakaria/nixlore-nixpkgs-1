From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.tests.modules: create nix-unit test scaffolding
Date: Wed, 12 Feb 2025 11:02:23 +0000
Message-ID: <381342.c2653381406@nixpkgs.nixlore.dev>
In-Reply-To: <381342@nixpkgs.nixlore.dev>
References: <381342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381342#issuecomment-2653381406
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We currently run the suite against multiple Nix versions. If we have a pairing of `nix-unit` for each of them, I suppose we can continue to do so.

> allows to load the test for debugging into the `nix repl` as it is just an attribute set.

Does that include intermediate values, like the whole `evalModules` result for example?
In the example, it seems that the only exposed values are the ones that are compared.
