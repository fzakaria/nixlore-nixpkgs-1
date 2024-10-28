From: "razielgn" <razielgn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openfoam-com: init at 2412 (plus 2406)
Date: Mon, 28 Oct 2024 10:03:56 +0000
Message-ID: <329213.c2441124939@nixpkgs.nixlore.dev>
In-Reply-To: <329213@nixpkgs.nixlore.dev>
References: <329213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329213#issuecomment-2441124939
X-GitHub-Login: razielgn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I recently found out that a dependency's derivation (`scotch`) has recently been split out into `$out` and `$dev`.
This derivation still compiles but fails to see it and use it, resulting in a crash at runtime on a subset of binaries.
I will try to figure this out soon, it's not easy because the build scripts assume scothc's `.so`s and `.h`s files live in the same tree.
