From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc: add "Organizing packages with callPackage" chapter
Date: Mon, 04 Dec 2023 19:11:07 +0000
Message-ID: <270696.rc1414363683@nixpkgs.nixlore.dev>
In-Reply-To: <270696.rc1412898648@nixpkgs.nixlore.dev>
References: <270696@nixpkgs.nixlore.dev> <270696.rc1412898648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270696#discussion_r1414363683
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/using/organizing.chapter.md b/doc/using/organizing.chapter.md
> @@ -0,0 +1,96 @@
> +# Organizing packages with callPackage {#chap-organizing}

Could you update the `CONTRIBUTING.md` or `doc/README.md` to update this guidance? It would've saved me time writing and formatting this here, and it'll scale better than asking each relevant PR to move.

If tutorials and guides live in nix.dev and not in the manuals, https://nixos.org/learn should say that and we should make an [announcement post](https://nixos.org/blog/announcements) to explain the change. The last time I checked, nix.dev was [the "Nix community cookbook"](https://github.com/NixOS/nix.dev/blob/7c4daba3ad01f2646f02f60a652fed9ca4508573/source/index.rst), not the source for all Nix documentation.
