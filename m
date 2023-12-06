From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: Rename to Nixpkgs reference manual and restate purpose
Date: Wed, 06 Dec 2023 00:28:22 +0000
Message-ID: <272183.rc1416466361@nixpkgs.nixlore.dev>
In-Reply-To: <272183.rc1416039944@nixpkgs.nixlore.dev>
References: <272183@nixpkgs.nixlore.dev> <272183.rc1416039944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272183#discussion_r1416466361
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/README.md b/doc/README.md
> @@ -1,13 +1,15 @@
> [...]
> 
> -This directory houses the sources files for the Nixpkgs manual.
> +This directory houses the sources files for the Nixpkgs reference manual.
> 
> -You can find the [rendered documentation for Nixpkgs `unstable` on nixos.org](https://nixos.org/manual/nixpkgs/unstable/).
> -The rendering tool is [nixos-render-docs](../pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs), sometimes abbreviated `nrd`.
> +Going forward, it should only contain [reference](https://nix.dev/contributing/documentation/diataxis#reference) documentation.
> +For tutorials and guides, contribute to <https://nix.dev/> instead.

As a contributor, keeping documentation in the nix.dev repo will make me far less likely to contribute to it, compared to the documentation being stored in the relevant repositories (Nix documentation in the Nix repository, Nixpkgs documentation in the Nixpkgs repository). Being able to write, review, and merge code and documentation changes together, in the same place, is a huge boon and not one I would lightly discard.

I'll note this is orthogonal to the documentation being on one domain; for example, right now, the Nix, NixOS, and Nixpkgs documentation lives on nixos.org, despite being built from several different repositories. It would be nice if nix.dev could continue that.
