From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Ensure all jobset attributes evaluate, and check that in CT
Date: Mon, 04 Dec 2023 20:45:07 +0000
Message-ID: <269356.rc1414472531@nixpkgs.nixlore.dev>
In-Reply-To: <269356@nixpkgs.nixlore.dev>
References: <269356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269356#discussion_r1414472531
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/tests/default.nix b/tests/default.nix
> @@ -0,0 +1,28 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -I nixpkgs=. ./. --pure --run true

Not a fan of this. How about a simple `nix-build` that builds a script?
