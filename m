From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: Rename to Nixpkgs reference manual and restate purpose
Date: Wed, 06 Dec 2023 00:03:30 +0000
Message-ID: <272183.rc1416452673@nixpkgs.nixlore.dev>
In-Reply-To: <272183.rc1416039944@nixpkgs.nixlore.dev>
References: <272183@nixpkgs.nixlore.dev> <272183.rc1416039944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272183#discussion_r1416452673
X-GitHub-Login: fricklerhandwerk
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

> is the documentation team going to move the Nix manual, Nixpkgs manual, and NixOS manual into the nix.dev repo?

Yes, working on that. First step is the [Nix manual](https://nix.dev/reference/nix-manual) (currently as a copy), and the others need a bit more work to splice out of the nixos.org setup cleanly.

@9999years these days I'm inclined to put everything in one repository if I can, and that *could* be a future of nix.dev. Moving all of it into Nixpkgs would make a few things simpler. But concerning documentation we have a lot more editorial than technical, and the actual technical trouble is about the code itself, not how we *make* the documentation. And by editorial I mean:
- How many people actually understand what's going on
- How many people can contribute effectively
- Which information is written down at all
- Quality and correctness of information that is written down somewhere
- How the information is organised for readers and how easy it is to navigate

Better infrastructure helps with that, but only a bit.
