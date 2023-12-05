From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc: add "Organizing packages with callPackage" chapter
Date: Tue, 05 Dec 2023 02:44:35 +0000
Message-ID: <270696.rc1414783475@nixpkgs.nixlore.dev>
In-Reply-To: <270696.rc1412898648@nixpkgs.nixlore.dev>
References: <270696@nixpkgs.nixlore.dev> <270696.rc1412898648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270696#discussion_r1414783475
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/using/organizing.chapter.md b/doc/using/organizing.chapter.md
> @@ -0,0 +1,96 @@
> +# Organizing packages with callPackage {#chap-organizing}

> Could you update the `CONTRIBUTING.md` or `doc/README.md` to update this guidance?

Good point, yes: https://github.com/NixOS/nixpkgs/pull/272183

No worries about the formatting though, nix.dev also uses Markdown with only minor differences.

> If tutorials and guides live in nix.dev and not in the manuals, https://nixos.org/learn should say that and we should make an [announcement post](https://nixos.org/blog/announcements) to explain the change. The last time I checked, nix.dev was [the "Nix community cookbook"](https://github.com/NixOS/nix.dev/blob/7c4daba3ad01f2646f02f60a652fed9ca4508573/source/index.rst), not the source for all Nix documentation.

Yeah things are changing, nix.dev became the official home for documentation not too long ago. Slowly though, things still need to be figured out, but that's what the docs team is working towards.
